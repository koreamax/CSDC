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
      보안기능 결정에 사용되는 <br>부적절한 입력값
    </h1>

    <form action="Improper_input_validation2.jsp" method="POST">
      아이디: <input type="text" name="username"><br>
      비밀번호: <input type="text" name="password">
      <input type="submit" value="Submit">
    </form>
  </div>
</body>

</html>