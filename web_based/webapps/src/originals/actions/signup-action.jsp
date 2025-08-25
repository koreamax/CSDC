<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.*" %>
<%@ page import="java.net.*"%>
<%@ page import="java.util.*" %>
<%@ page import="user.*" %>

<% request.setCharacterEncoding("UTF-8"); %>
<jsp:useBean id="user" class="user.User" scope="page" />
<jsp:setProperty name="user" property="userID" />
<jsp:setProperty name="user" property="userPassword" />
<jsp:setProperty name="user" property="userName" />
<jsp:setProperty name="user" property="userGender" />
<jsp:setProperty name="user" property="userEmail" />

<%@ include file="/WEB-INF/jspf/getuserid.jspf" %>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <%
        if (userID != null) {
            PrintWriter script = response.getWriter();
            script.println("<script>");
            script.println("alert('이미 로그인이 되어 있습니다.')");
            script.println("location.href = '/index.jsp'");
            script.println("history.back()");
            script.println("</script>");
        } 
        if (user.getUserID() == null || user.getUserPassword() == null || user.getUserName() == null 
            || user.getUserGender() == null || user.getUserEmail() == null) {
            PrintWriter script = response.getWriter();
            script.println("<script>");
            script.println("alert('입력이 안된 사항이 있습니다.')");
            script.println("history.back()");
            script.println("</script>");
        } else {

        ///////// 원본 코드 //////////
        //	UserDAO userDAO = new UserDAO();
        //	int result = userDAO.register(user);
        ////////////////////////////////

        ////////// 취약 코드 /////////////////
            URL url = new URL("http://127.0.0.1:8080/register");
            HttpURLConnection conn = (HttpURLConnection)url.openConnection();
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            conn.setRequestProperty("content-type", "multipart/form-data");
            
            OutputStream outstream = conn.getOutputStream();
            byte data[] = Serialization.serialize(user);
            outstream.write(data);
            outstream.close();
        
            int result = conn.getResponseCode();
            System.out.println("register : " + result);
            conn.disconnect();
        ////////////////////////////////////

            if (result == -1) {
                PrintWriter script = response.getWriter();
                script.println("<script>");
                script.println("alert('이미 존재하는 아이디입니다. 다시 입력해주세요.')");
                    script.println("history.back()");
                    script.println("</script>");
            } else if (result == 1) {
                // 다른 사용자 계정 로그인(원본), 로그인 성공 시 쿠키에 userID 저장
                Cookie cookie = new Cookie("userID", user.getUserID());
                cookie.setPath("/");
                cookie.setMaxAge(86400); // 쿠키 유효 기간 설정 (1일)
                response.addCookie(cookie);

                // 다른 사용자 계정 로그인(시큐어 코딩)
                // session.setAttribute("userID", user.getUserID());
                
                PrintWriter script = response.getWriter();
                script.println("<script>");
                script.println("location.href = '/index.jsp'");
                    script.println("</script>");
            }
        }
    %>
</body>

</html>