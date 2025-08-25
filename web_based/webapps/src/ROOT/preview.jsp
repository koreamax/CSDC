<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.PrintWriter" %>
<%@ page import="java.io.File" %>
<%@ page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy" %>
<%@ page import="com.oreilly.servlet.MultipartRequest" %>
<%@ page import="bbs.*" %>
<%@ page import="filetransfer.FileDAO" %>

<%
    request.setCharacterEncoding("UTF-8");
    String realFolder= request.getServletContext().getRealPath("/upload");
    MultipartRequest multipartRequest = new MultipartRequest(request, realFolder, 1024*1024*500, "UTF-8", new DefaultFileRenamePolicy());
    String bbsTitle = multipartRequest.getParameter("bbsTitle");
    String bbsContent = multipartRequest.getParameter("bbsContent");
    if (bbsTitle == null || "".equals(bbsTitle)) bbsTitle = "제목없음";
    if (bbsContent == null || "".equals(bbsContent)) bbsContent = "내용이 없습니다";
%>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <jsp:include page="/components/header.jsp" />
    <section class="content-section">
        <div class="content-section__aside">
            <h5 class="content-section__heading">1:1 문의 글 미리보기</h5>
        </div>
        <div class="content-section__main">
            <div class="content-block--aside">
                <div class="content-block__main">
                    <h2 class="content-block__heading">
                        <script type="text/javascript">document.write('<%= bbsTitle %>')</script>
                    </h2>
                    <p class="content-block__copy"><%= bbsContent %></p>
                    <!-- TODO: Implement write action directly on this page -->
                    <form class="form" action="/actions/write-action.jsp" method="post" enctype="multipart/form-data">
                        <div class="form__body">
                            <!-- TODO: Use lowercase in name, id and for attribute -->
                            <input class="text-input__field" name="bbsTitle" id="bbsTitle" type="text" maxlength="100"
                                hidden>
                            <textarea class="text-area__field" name="bbsContent" id="bbsContent" cols="30" rows="10"
                                maxlength="2048" hidden></textarea>
                            <input class="file-uploader__button--tertiary" name="file" id="file" type="file" hidden>
                            <input class="checkbox__input" name="isPrivate" id="isPrivate" type="checkbox"
                                value="isPrivate" hidden>
                        </div>
                        <div class="form__footer">
                            <div class="button-group">
                                <a class="button button--tertiary" href="/write.jsp">글쓰기 화면으로 돌아가기</a>
                                <a class="button button--tertiary" href="/bbs.jsp">취소</a>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>