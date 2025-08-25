<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.PrintWriter" %>
<%@ page import="user.UserDAO" %>

<% request.setCharacterEncoding("UTF-8"); %>
<jsp:useBean id="user" class="user.User" scope="page" />
<jsp:setProperty name="user" property="userID" />
<jsp:setProperty name="user" property="userPassword" />

<%@ include file="/WEB-INF/jspf/getuserid.jspf" %>

<%
    String role = null;
    String message = null;
    Cookie cookie;
    
    if (userID != null) {
        message = "이미 로그인이 되어 있습니다.";
        response.sendRedirect("/");
    } else {
        UserDAO userDAO = new UserDAO();
        int result = userDAO.login(user.getUserID(), user.getUserPassword());
        
        if (result == 1) {
            // 다른 사용자 계정 로그인(원본), 로그인 성공 시 쿠키에 userID 저장
            //String trimmedUserID = user.getUserID().replaceAll(" ", "");
           // cookie = new Cookie("userID", trimmedUserID);
           // cookie.setPath("/");
          //  cookie.setMaxAge(86400); // 쿠키 유효 기간 설정 (1일)
           // response.addCookie(cookie);

            // 다른 사용자 계정 로그인(시큐어 코딩)
            session.setAttribute("userID", user.getUserID());

            // 로그인 성공 시 쿠키에 role 저장
            if ("admin".equals(user.getUserID())) {
                role = "admin";
            } else {
                role = "user";
            }

            cookie = new Cookie("role", role);
            cookie.setPath("/");
            cookie.setMaxAge(86400); // 쿠키 유효 기간 설정 (1일)
            response.addCookie(cookie);
        
            response.sendRedirect("/");
            return;
        } else if (result == 0) {
            message = "비밀번호가 틀립니다.";
        } else if (result == -1) {
            message = "존재하지 않는 아이디입니다.";
        } else if (result == -2) {
            message = "데이터베이스 오류가 발생했습니다.";
        }
%>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <script>
        alert('<%= message %>');
        history.back();
    </script>
</body>

</html>

<% } %>