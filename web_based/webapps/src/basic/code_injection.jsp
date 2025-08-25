<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <style>
    .form-control {
      width: 80%; /* adjust as needed */
    }
  </style>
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

    <form action="code_injection_result.jsp" method="POST">
      입력: <textarea name="context" id="reservationXML" class="form-control" rows="20"></textarea>
      <input type="submit" value="제출">
    </form>
  </div>
</body>

</html>
