<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
      코드 삽입
    </h1>

    <form accept-charset="UTF-8">   
     <%
      request.setCharacterEncoding("UTF-8");
      String text = request.getParameter("context");  %>
      입력: <%= text%>
    </form>
  </div>
</body>

</html>

