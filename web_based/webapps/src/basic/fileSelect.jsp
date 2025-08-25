<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!doctype html>
    <html lang="ko">

    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Welcome Page</title>
        <link rel="stylesheet" href="css/Navbar.css">
        <link rel="stylesheet" href="css/WelcomePage.css">
    </head>

    <body>
        <h1>
            위험한 형식 파일 업로드
        </h1>
        <form action="fileUpload.jsp" name="fileForm" method="post" enctype="multipart/form-data">
            작성자: <input type="text" name="user"><br>
            제목: <input type="text" name="title"><br>
            파일명: <input type="file" name="uploadFile" id="file"><br>
            <input type="submit" value="파일 업로드">
        </form>
        <script>
            document.getElementById("file").addEventListener("change", function (event) {
                var fileInput = event.target;
                var fileName = fileInput.value;
                var fileExtension = fileName.substring(fileName.lastIndexOf(".") + 1).toLowerCase();
                if (!(fileExtension == "jpg" || fileExtension == "png")) {
                    alert("JPG, PNG 파일만 업로드 가능합니다!");
                    fileInput.value = ""; // 파일 선택 취소
                }
            });
        </script>
    </body>

    </html>