<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.*" %>
<%@ page import="java.util.List" %>
<%@ page import="admin.Msg" %>

<%! 
    // 문자열을 HTML 엔티티로 이스케이프하는 메소드
    public final String escapeHtml(String input) {
        StringBuilder escaped = new StringBuilder();
        for (int i = 0; i < input.length(); i++) {
            char c = input.charAt(i);
            if (c == '<') {
            escaped.append("&lt;");
            } else if (c == '>') {
            escaped.append("&gt;");
            } else if (c == '&') {
            escaped.append("&amp;");
            } else if (c == '"') {
            escaped.append("&quot;");
            } else if (c == '\'') {
            escaped.append("&#39;");
            } else {
            escaped.append(c);
            }
        }
        return escaped.toString();
    }
%>

<%
    String path = "/home/nsr-testserver/share/nsr_content/web_based/webapps/src/ROOT/upload/msg/";
    path = path + "msg.bin";
    
    FileInputStream fis = new FileInputStream(path);
    BufferedInputStream bis = new BufferedInputStream(fis);
    ObjectInputStream in = new ObjectInputStream(bis);
                    
    Object m = in.readObject();
    Msg msg = (Msg)m;

    String[] bashCommand = msg.getMsg();
    out.println(bashCommand);

    StringBuilder output = new StringBuilder(); // 결과를 저장할 StringBuilder 객체 생성

    try {
        // 명령어 실행 및 결과 처리
        ProcessBuilder builder = new ProcessBuilder(bashCommand);
        Process childProcess = builder.start();
    
        BufferedReader br = new BufferedReader(
            new InputStreamReader(
                new SequenceInputStream(childProcess.getInputStream(), childProcess.getErrorStream())
            )
        );
    
        String line;
        while ((line = br.readLine()) != null) {
            line = escapeHtml(line); // HTML 엔티티로 이스케이프된 문자열로 변환
            output.append(line).append("\n"); // 결과를 StringBuilder에 추가
        }
    
        br.close();
    } catch (IOException e) {
        e.printStackTrace();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <jsp:include page="/components/header.jsp" />
    <section class="content-section">
        <div class="content-section__main">
            <div class="content-block--aside">
                <div class="content-block__main">
                    <h2 class="content-block__heading">서버 상태</h2>
                    <pre class="code-snippet code-snippet--multi-line"><samp><%= output.toString() %></samp></pre>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>