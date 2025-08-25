<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.PrintWriter" %>

<%@ include file="/WEB-INF/jspf/getuserid.jspf" %>

<%
    if (userID == null) {
        response.sendRedirect("/login.jsp");
    }
%>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <jsp:include page="/components/header.jsp" />
    <section class="content-section">
        <div class="content-section__main">
            <div class="content-block--aside">
                <div class="content-block__main">
                    <h2 class="content-block__heading">1:1 문의 글쓰기</h2>
                    <form class="form" action="/actions/write-action.jsp" method="post" enctype="multipart/form-data">
                        <div class="form__body">
                            <div class="text-input">
                                <!-- TODO: Use lowercase in name, id and for attribute -->
                                <label class="label" for="bbsTitle">제목</label>
                                <input class="text-input__field" name="bbsTitle" id="bbsTitle" type="text"
                                    maxlength="100">
                            </div>
                            <div class="text-area">
                                <label class="label" for="bbsContent">내용</label>
                                <textarea class="field" name="bbsContent" id="bbsContent" cols="30" rows="10"
                                    maxlength="200"></textarea>
                            </div>
                            <div class="file-uploader">
                                <label class="label" for="file">파일 업로드</label>
                                <input class="file-uploader__button--tertiary" name="file" id="file" type="file">
                            </div>
                            <div class="checkbox">
                                <input class="checkbox__input" name="isPrivate" id="isPrivate" type="checkbox"
                                    value="isPrivate">
                                <label class="label" for="isPrivate">비밀글</label>
                            </div>
                        </div>
                        <div class="form__footer">
                            <div class="button-group">
                                <button class="button button--primary" type="submit">글쓰기</button>
                                <button class="button button--tertiary" type="button" onclick="preview(this.form)">글
                                    미리보기</button>
                                <a class="button button--tertiary" href="bbs.jsp">취소</a>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
    <script>
        function preview(form) {
            form.action = "preview.jsp";
            form.submit();
        }
        document.getElementsByClassName("form")[0].onsubmit = function (e) {
            var fileInput = document.getElementById("file");
            var maxSize = 1024 * 1024 * 10; // 10MB
            // if (fileInput.files[0].size > maxSize) {
            //     alert("10MB 이상 용량 초과 파일입니다.");
            //     e.preventDefault(); // Cancel the submit
            // }
            var fileType = fileInput.files[0].type;
            // if (!(fileType.endsWith("jpeg") || fileType.endsWith("png"))) {
            //     alert("업로드 불가능한 파일입니다. JPG, PNG 파일만 올릴 수 있습니다.");
            //     e.preventDefault(); // Cancel the submit
            // }
        }
    </script>
</body>

</html>