<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
    <h1>
      SQL 삽입
    </h1>

    <form action="index.jsp" method="POST">
      아이디: <input type="text" name="username"><br>
      패스워드: <input type="text" name="password">
      <input type="submit" value="Submit">
    </form>

    <%
            request.setCharacterEncoding("UTF-8");

            String id = request.getParameter("username");
            String pwd = request.getParameter("password");

            MemberDAO md = new MemberDAO();
			
            int result = md.checkUser(id, pwd);
            
            if(result == 1){
                %>
    <script>alert('<%=id%>님 환영합니다.'); history.back();</script><%
            }else if(result == 0){
                %>
    <script>alert('비밀번호가 틀렸습니다.'); history.back();</script><%
            }else{
                %>
    <script>alert('존재하지 않는 아이디입니다.'); history.back();</script><%
            }
        %>
  </div>
</body>

</html>