<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.PrintWriter" %>
<%@ page import="javax.servlet.http.Cookie" %>

<%
    String message = null;
    
    // 쿠키 삭제
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if (cookie.getName().equals("userID") || cookie.getName().equals("role")) {
                cookie.setPath("/");
                cookie.setMaxAge(0);
                response.addCookie(cookie);
            }
        }
    }
    session.invalidate();
        
    message = "로그아웃 되었습니다.";
    response.sendRedirect("/");
%>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <div class="modal fade" id="logoutAlert" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h1 class="modal-title fs-5" id="logoutAlertLabel">로그아웃되었습니다.</h1>
                    <a class="modal-close" href="index.jsp"></a>
                </div>
                <div class="modal-body"> d </div>
                <div class="modal-footer"> d </div>
            </div>
        </div>
    </div>
    <script>
        document.onload = function () {
            history.back()
        };
    </script>
</body>

</html>