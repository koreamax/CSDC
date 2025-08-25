<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <style>
    .form-control {
      width: 300px; /* adjust as needed */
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
      XML 외부 개체 참조
    </h1>

    <form action="XML result.jsp" method="POST">
      <p class="mb-7">XML 문서를 선택하여 업로드해주세요.</p>
      <div class="mb-10">
        <label for="xmlFile" class="form-label">XML 파일 선택</label>
        <input type="file" name="xmlFile" id="xmlFile" class="form-control-file">
      </div>
      <input type="submit" value="제출">
    </form>
  </div>
</body>

</html>