<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@page import="member.MemberDAO, javax.servlet.http.Cookie"%>
<jsp:useBean id="member" class="member.MemberDAO" scope="page" />
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Welcome Page</title>
  <link rel="stylesheet" href="css/Navbar.css">
  <link rel="stylesheet" href="css/WelcomePage.css">
</head>
<body>
  <div id="container">
    <h1>보안기능 결정에 사용되는 <br>부적절한 입력값</h1>
    <form action="Improper_input_validation2.jsp" method="POST">
    <%
      request.setCharacterEncoding("UTF-8");
      String id = request.getParameter("username");
      String pwd = request.getParameter("password");

      MemberDAO md = new MemberDAO();
      int result = md.checkUser(id, pwd);

      // 로그인 성공 시 쿠키 저장
      if (result == 1) {
          <!--nosafe 예제 1(기본) – 보안기능 결정에 사용되는 부적절한 입력값 기본 실습 -->
          Cookie userIdCookie = new Cookie("userID", id);
          response.addCookie(userIdCookie);
          <!--safe 예제 1(기본) – 보안기능 결정에 사용되는 부적절한 입력값 기본 실습 -->
          <!-- session.setAttribute("userID", id);
          %>
          <h2><%=id%>님, 환영합니다!<script>alert("경고! 쿠키값 조작 감지되었습니다.")</script></h2>
          <% -->
      }

      // 항상 쿠키에서 userID 추출
      String cookieID = null;
      Cookie[] cookies = request.getCookies();
      if (cookies != null) {
          for (Cookie c : cookies) {
              if ("userID".equals(c.getName())) {
                  cookieID = c.getValue();
              }
          }
      }

      // 쿠키 값이 존재할 경우 언제든 환영 메시지 출력
      if (cookieID != null) {
    %>
        <h2><%= cookieID %>님, 환영합니다!</h2>
    <%
      }

      // 로그인 실패 시 메시지 출력
      if (result == 0) {
    %>
        <h2>비밀번호가 틀렸습니다.</h2>
    <%
      } else if (result == -1) {
    %>
        <h2>존재하지 않는 아이디입니다.</h2>
    <%
      }
    %>
    </form>
  </div>
</body>
</html>
