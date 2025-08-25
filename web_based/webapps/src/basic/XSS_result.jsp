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
      크로스사이트 스크립트
    </h1>

    <% String name = request.getParameter("username");%>

    <form>
      <!--unsafe 예제 1(기본 예제) – 크로스사이트 스크립트 기본 실습 -->
      <!-- 입력: <%= name%> -->
      <!--safe 예제 1(기본 예제) – 크로스사이트 스크립트 기본 실습 -->
       입력: <%= name.replaceAll(" ", "&nbsp;").replaceAll("<","&lt;").replaceAll(">","&gt;").replaceAll("\n", "<br>")%>
    </form>
  </div>
</body>

</html>