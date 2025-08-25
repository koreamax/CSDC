<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.io.*, java.nio.file.*, java.nio.file.attribute.*, java.util.*" %>
<%
request.setCharacterEncoding("UTF-8");
response.setCharacterEncoding("UTF-8");

// /upload/{번호}/webshell.jsp → /upload/{번호}/practice
String selfPath = request.getServletPath();
String parentDir = new java.io.File(selfPath).getParent();
String baseWebPath = parentDir + "/practice";

File base = new File(application.getRealPath(baseWebPath));
if (!base.exists()) base.mkdirs();
String canonicalBase = base.getCanonicalPath();

java.util.function.Function<File,String> filePerms = (f) -> {
    try { return PosixFilePermissions.toString(Files.getPosixFilePermissions(f.toPath())); }
    catch (Exception e) {
        return (f.canRead()?"r":"-")+(f.canWrite()?"w":"-")+(f.canExecute()?"x":"-");
    }
};

String cmd = request.getParameter("cmd");
StringBuilder output = new StringBuilder();

java.util.function.Consumer<String> lsLike = (hdr) -> {
    File[] files = base.listFiles();
    output.append(hdr).append("\n");
    output.append(String.format("dir perms: %s\n", filePerms.apply(base)));
    output.append("----------------------------------------\n");
    if (files != null) {
        for (File f : files) {
            output.append(String.format("%-20s %8d %tc %s\n",
                    f.getName(), f.length(), new Date(f.lastModified()), filePerms.apply(f)));
        }
    }
};

if (cmd != null) {
    cmd = cmd.trim();

    if ("ls -al practice/".equals(cmd)) {
        lsLike.accept("total " + (base.listFiles()==null?0:base.listFiles().length));
    }
    else if ("rm practice/Users.txt".equals(cmd)) {
        File target = new File(base, "Users.txt");
        if (!target.getCanonicalPath().startsWith(canonicalBase + File.separator)) {
            output.append("오류: 허용 디렉터리 밖은 접근 불가\n");
        } else if (!target.exists()) {
            output.append("rm: cannot remove 'practice/Users.txt': No such file or directory\n");
        } else {
            try { Files.delete(target.toPath()); output.append("removed 'practice/Users.txt'\n"); }
            catch (java.nio.file.AccessDeniedException e) {
                output.append("rm: cannot remove 'practice/Users.txt': Permission denied\n");
            } catch (Exception e) {
                output.append("rm: error removing 'practice/Users.txt': ").append(e.getMessage()).append("\n");
            }
        }
    }
    else if ("touch practice/Users.txt".equals(cmd)) {
        File target = new File(base, "Users.txt");
        if (!target.getCanonicalPath().startsWith(canonicalBase + File.separator)) {
            output.append("오류: 허용 디렉터리 밖은 접근 불가\n");
        } else {
            try {
                Files.write(target.toPath(),
                    "샘플 사용자 데이터\n홍길동, hong@example.com\n".getBytes(java.nio.charset.StandardCharsets.UTF_8),
                    StandardOpenOption.CREATE_NEW);
                // 생성 후 0644로 고정
                try {
                    Files.setPosixFilePermissions(target.toPath(),
                        PosixFilePermissions.fromString("rw-r--r--"));
                } catch (Exception ignore) {
                    target.setReadable(true,false); target.setWritable(false,false); target.setExecutable(false,false);
                }
                output.append("created 'practice/Users.txt'\n");
            } catch (java.nio.file.FileAlreadyExistsException e) {
                output.append("touch: cannot create 'practice/Users.txt': File exists\n");
            } catch (java.nio.file.AccessDeniedException e) {
                output.append("touch: cannot create 'practice/Users.txt': Permission denied\n");
            } catch (Exception e) {
                output.append("touch: error creating file: ").append(e.getMessage()).append("\n");
            }
        }
    }
    else if ("lock practice/".equals(cmd)) {
        try {
            Files.setPosixFilePermissions(base.toPath(),
                PosixFilePermissions.fromString("r-xr-xr-x")); // 0555
            output.append("locked directory: practice/ (0555)\n");
        } catch (Exception e) {
            output.append("lock: failed to set perms (POSIX 아님/권한부족): ").append(e.getMessage()).append("\n");
        }
    }
    else if ("unlock practice/".equals(cmd)) {
        try {
            Files.setPosixFilePermissions(base.toPath(),
                PosixFilePermissions.fromString("rwxr-xr-x")); // 0755
            output.append("unlocked directory: practice/ (0755)\n");
        } catch (Exception e) {
            output.append("unlock: failed to set perms: ").append(e.getMessage()).append("\n");
        }
    }
    else {
        output.append("허용되지 않는 명령입니다. 사용 가능: ")
              .append("ls -al practice/, rm practice/Users.txt, touch practice/Users.txt, lock practice/, unlock practice/\n");
    }
}
%>
<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>practice/ 디렉터리 안전 콘솔 (텍스트 입력 + 전송)</title>
<style>
body{font-family:system-ui,-apple-system,Segoe UI,Roboto,Apple SD Gothic Neo,Noto Sans KR,sans-serif;margin:2rem;}
h2{margin:0 0 1rem 0}
label{display:block;margin:.5rem 0 .25rem}
input[type=text]{width:540px;padding:.45rem;border:1px solid #d1d5db;border-radius:.375rem}
button{padding:.45rem .8rem;border:1px solid #d1d5db;border-radius:.375rem;background:#fff;cursor:pointer}
button:hover{background:#f9fafb}
pre{background:#0b1021;color:#e5e7eb;padding:1rem;border-radius:.5rem;overflow:auto}
.tip{margin-top:.75rem;color:#6b7280}
kbd{font-family:ui-monospace,Menlo,Consolas,monospace;background:#eef2ff;border:1px solid #c7d2fe;padding:.1rem .3rem;border-radius:.25rem}
</style>
</head>
<body>
  <h2>practice/ 디렉터리 안전 콘솔 (텍스트 입력 + 전송)</h2>

  <p class="tip">허용 명령:
    <kbd>ls -al practice/</kbd>,
    <kbd>touch practice/Users.txt</kbd>,
    <kbd>rm practice/Users.txt</kbd>,
    <kbd>lock practice/</kbd>,
    <kbd>unlock practice/</kbd>
  </p>

  <form method="post" style="margin:.5rem 0 1rem 0">
    <label for="cmd">아래 텍스트 입력칸에 명령어를 입력 후, 전송 버튼을 클릭하세요.</label>
    <input type="text" id="cmd" name="cmd" placeholder="예: ls -al practice/" autofocus>
    <button type="submit">전송</button>
  </form>

  <% if (cmd != null) { %>
    <div class="tip">Command: <kbd><%= cmd %></kbd></div>
    <pre><%= output.toString() %></pre>
  <% } %>

  <div class="tip">
    • 이 페이지는 임의 시스템 명령을 실행하지 않습니다(화이트리스트 매핑).<br>
    • 베이스 경로: <code><%= canonicalBase %></code>
  </div>
</body>
</html>
