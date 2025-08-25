<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.io.*, java.nio.file.*, java.nio.file.attribute.*, java.util.*" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    // ── URL에서 /upload/{번호}/ 를 자동 추출해 practice 경로로 지정 ───────────────
    String selfPath = request.getServletPath();                // /upload/7/console.jsp
    String parentDir = new java.io.File(selfPath).getParent(); // /upload/7
    String baseWebPath = parentDir + "/practice";

    File base = new File(application.getRealPath(baseWebPath));
    String canonicalBase = base.getCanonicalPath();
    if (!base.exists()) base.mkdirs();

    String action = request.getParameter("action");
    if (action == null) action = "list";

    // 디렉터리 탈출 방지
    java.util.function.Function<File, Boolean> inBase = (f) -> {
        try {
            return f.getCanonicalPath().startsWith(canonicalBase + File.separator);
        } catch (IOException e) { return false; }
    };
%>
<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>practice/ 안전 파일 콘솔</title>
<style>
body{font-family:system-ui,-apple-system,Segoe UI,Roboto,Apple SD Gothic Neo,Noto Sans KR,sans-serif;margin:2rem;}
code{background:#f6f8fa;padding:.2rem .35rem;border-radius:.3rem}
table{border-collapse:collapse;width:100%}
th,td{border:1px solid #e5e7eb;padding:.5rem;text-align:left}
.btn{padding:.4rem .8rem;border:1px solid #d1d5db;border-radius:.375rem;background:#fff;cursor:pointer}
.btn:hover{background:#f9fafb}
.msg{padding:.6rem .8rem;margin:.5rem 0;border-radius:.375rem}
.ok{background:#ecfdf5;border:1px solid #10b98126}
.warn{background:#fff7ed;border:1px solid #f59e0b26}
.err{background:#fef2f2;border:1px solid #ef444426}
</style>
</head>
<body>
<h2>practice/ 디렉터리 안전 콘솔</h2>

<form method="get" style="display:inline-block;margin-right:.5rem">
  <input type="hidden" name="action" value="list">
  <button class="btn" type="submit">목록 새로고침</button>
</form>

<form method="post" style="display:inline-block;margin-right:.5rem"
      onsubmit="return confirm('Users.txt 파일을 생성할까요?');">
  <input type="hidden" name="action" value="create">
  <button class="btn" type="submit">Users.txt 생성</button>
</form>

<form method="post" style="display:inline-block"
      onsubmit="return confirm('Users.txt 파일을 삭제할까요?');">
  <input type="hidden" name="action" value="delete">
  <button class="btn" type="submit">Users.txt 삭제</button>
</form>

<hr>

<%
    try {
        if ("create".equalsIgnoreCase(action)) {
            File target = new File(base, "Users.txt");
            if (!inBase.apply(target)) {
                out.println("<div class='msg err'><b>오류:</b> 허용 디렉터리 밖은 접근 불가</div>");
            } else {
                try (FileWriter fw = new FileWriter(target)) {
                    fw.write("샘플 사용자 데이터\n");
                    fw.write("홍길동, hong@example.com\n");
                }
                out.println("<div class='msg ok'><b>성공:</b> Users.txt 생성 완료</div>");
            }
        } else if ("delete".equalsIgnoreCase(action)) {
            File target = new File(base, "Users.txt");
            if (!inBase.apply(target)) {
                out.println("<div class='msg err'><b>오류:</b> 허용 디렉터리 밖은 접근 불가</div>");
            } else if (!target.exists()) {
                out.println("<div class='msg warn'><b>정보:</b> Users.txt 파일이 없습니다.</div>");
            } else {
                target.delete();
                out.println("<div class='msg ok'><b>성공:</b> Users.txt 삭제 완료</div>");
            }
        }

        // 목록 출력
        File[] files = base.listFiles();
        out.println("<h3>practice/ 목록</h3>");
        out.println("<table><tr><th>이름</th><th>크기(bytes)</th><th>수정시각</th><th>권한</th></tr>");
        if (files != null && files.length > 0) {
            for (File f : files) {
                Path p = f.toPath();
                String perms;
                try {
                    Set<PosixFilePermission> ps = Files.getPosixFilePermissions(p);
                    perms = PosixFilePermissions.toString(ps);
                } catch (Exception e) {
                    perms = (f.canRead() ? "r" : "-") + (f.canWrite() ? "w" : "-") + (f.canExecute() ? "x" : "-");
                }
                out.println(String.format("<tr><td>%s</td><td>%d</td><td>%tc</td><td><code>%s</code></td></tr>",
                    f.getName(), f.length(), new Date(f.lastModified()), perms));
            }
        } else {
            out.println("<tr><td colspan='4'><em>파일이 없습니다.</em></td></tr>");
        }
        out.println("</table>");
    } catch (Exception e) {
        out.println("<div class='msg err'><b>예외:</b> " + e.toString() + "</div>");
    }
%>

</body>
</html>
