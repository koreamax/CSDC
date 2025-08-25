<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.*" %>
<%@ page import="bbs.*" %>
<%@ page import="filetransfer.FileDAO" %>

<%@ include file="/WEB-INF/jspf/getuserid.jspf" %>

<% 
    if (userID == null) {
        PrintWriter script = response.getWriter();
        script.println("<script>");
        script.println("alert('로그인을 하세요.')");
        script.println("location.href = '/login.jsp'");
        script.println("</script>");
    }

    int bbsID = 0;
    if (request.getParameter("bbsID") != null) {
        bbsID = Integer.parseInt(request.getParameter("bbsID"));
    }

    if (bbsID == 0) {
        PrintWriter script = response.getWriter();
        script.println("<script>");
        script.println("alert('유효하지 않는 글입니다.')");
        script.println("location.href = 'bbs.jsp'");
        script.println("history.back()");
        script.println("</script>");
    }

    Bbs bbs = new BbsDAO().getBbs(bbsID);
    if (!userID.equals(bbs.getUserID())) {
        PrintWriter script = response.getWriter();
        script.println("<script>");
        script.println("alert('권한이 없습니다.')");
        script.println("location.href = 'bbs.jsp'");
        script.println("history.back()");
        script.println("</script>");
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
                    <h2 class="content-block__heading">1:1 문의 수정</h2>
                    <form class="form" action="/actions/update-action.jsp?bbsID=<%= bbsID %>" method="post">
                        <div class="form__body">
                            <div class="text-input">
                                <!-- TODO: Use lowercase in name, id and for attribute -->
                                <label class="label" for="bbsTitle">제목</label>
                                <input class="field" name="bbsTitle" id="bbsTitle" type="text"
                                    value="<%= bbs.getBbsTitle() %>" maxlength="100">
                            </div>
                            <div class="text-area">
                                <label class="label" for="bbsContent">내용</label>
                                <textarea class="field" name="bbsContent" id="bbsContent"
                                    maxlength="2048"><%= bbs.getBbsContent() %></textarea>
                            </div>
                            <div class="file__container">
                                <label class="label" for="file">파일 업로드</label> <%
                  String directory = application.getRealPath("/upload/"+bbsID+"/");
                  File targetDir = new File(directory);
                  if (!targetDir.exists()) {
                      targetDir.mkdirs();
                  }
                  
                  String files[] = new File(directory).list();

                  if (files.length == 0) {
                %> <input class="file" type="file" name="file" id="file"> <%
                  } else {
                    for (String file : files) {
                      String downloadPath = request.getContextPath() + "/downloadAction?bbsID=" + bbsID + "&file=" + java.net.URLEncoder.encode(file, "utf-8");
                      String deletePath = request.getContextPath() + "/actions/file-delete-action.jsp?bbsID=" + bbsID + "&file=" + java.net.URLEncoder.encode(file, "utf-8");
                %> <div class="d-inline-flex rounded layer-1 mb-4">
                                    <a class="button button--ghost pe-12" href="<%= downloadPath %>"><%= file %></a>
                                    <button class="button button--icon-only button--expressive" type="button"
                                        data-bs-toggle="modal" data-bs-target="#fileDeletion">
                                        <img class="icon icon--trash-can">
                                    </button>
                                    <!-- Modal -->
                                    <div class="modal fade" id="fileDeletion" tabindex="-1"
                                        aria-labelledby="fileDeletionModal" aria-hidden="true">
                                        <div class="modal-dialog">
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <h1 class="modal-title fs-5" id="fileDeletionModal"> <%= file %> 삭제
                                                    </h1>
                                                </div>
                                                <div class="modal-body"> 정말 이 파일을 삭제하시겠습니까? 이 행동은 되돌릴 수 없습니다. </div>
                                                <div class="modal-footer">
                                                    <button class="button button--secondary" type="button"
                                                        data-bs-dismiss="modal">취소</button>
                                                    <a class="button button--danger" href="<%= deletePath %>">삭제</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div> <%
                    }
                  }
                %>
                            </div>
                            <div class="checkbox"> <% if (bbs.getIsPrivate()) { %> <input type="checkbox"
                                    name="isPrivate" id="isPrivate" checked> <% } else { %> <input type="checkbox"
                                    name="isPrivate" id="isPrivate"> <% } %> <label class="label"
                                    for="isPrivate">비밀글</label>
                            </div>
                        </div>
                        <div class="form__footer">
                            <input class="button button--primary" type="submit" value="글 수정">
                            <a class="button button--secondary" href="view.jsp?bbsID=<%= bbs.getBbsID() %>">취소</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>