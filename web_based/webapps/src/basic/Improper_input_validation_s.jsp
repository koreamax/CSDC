<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import ="member.MemberDAO" contentType="text/html; charset=UTF-8"%>
<jsp:useBean id="member" class="member.MemberDAO" scope="page" />
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Welcome Page</title>
  <link rel="stylesheet" href="css/Navbar.css">
  <link rel="stylesheet" href="css/WelcomePage.css">
</head>

<body>
  <div id="container">
    <h1>보안기능 결정에 사용되는 <br>부적절한 입력값</h1>
    <form action="Improper_input_validation.jsp" method="POST">
      <% request.setCharacterEncoding("UTF-8");
         String id = request.getParameter("username");
         String pwd = request.getParameter("password");
         MemberDAO md = new MemberDAO();
         int result = md.checkUser(id, pwd);
      
         if (result == 1) {
            session.setAttribute("userID", id);
            %>
            <h2><%=id%>님, 환영합니다!<script>alert("경고! 쿠키값 조작 감지되었습니다.")</script></h2>
            <% 
         } else if (result == 0) {
            %>
            <h2><br>비밀번호가 틀렸습니다.</br></h2>
            <% 
         } else {
            %>
            <br>존재하지 않는 아이디입니다.</br>
            <% 
         }
      %>
    </form>
  </div>
</body>
</html>