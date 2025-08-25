<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.*" %>
<%@ page import="bbs.*" %>
<%@ page import="filetransfer.FileDAO" %>

<%@ include file="/WEB-INF/jspf/getuserid.jspf" %>

<% 
    int bbsID = 0;
    String role = null;
    String message = null;
    Cookie[] cookiess = request.getCookies();

    if (request.getParameter("bbsID") != null) {
        bbsID = Integer.parseInt(request.getParameter("bbsID"));
    }

    if (cookiess != null) {
        for (Cookie cookie : cookiess) {
            if (cookie.getName().equals("role")) {
                role = cookie.getValue();
                break;
            }
        }
    }
        
    if (bbsID == 0) {
        message = "유효하지 않은 글입니다.";
        session.setAttribute("message", message);
        request.getRequestDispatcher("show_alert.jsp").forward(request, response);
    }
    
    Bbs bbs = new BbsDAO().getBbs(bbsID);
    Boolean isPrivate = bbs.getIsPrivate();
    String authorID = bbs.getUserID();
    String bbsContent = bbs.getBbsContent();
    if(bbsContent.matches("[\\w]*") == false){
            PrintWriter script = response.getWriter();
            script.println("<script>");
            script.println("alert('입력값에 코드를 작성하지 마시오.')");
            script.println("history.back()");
            script.println("</script>");
    }

    if (isPrivate && !"admin".equals(role) && !authorID.equals(userID)) {
        message = "비밀글입니다.";
        session.setAttribute("message", message);
        request.getRequestDispatcher("/show-alert.jsp").forward(request, response);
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
                    <% if (bbs.getIsPrivate() == true) { %>
                    <p class="mb-2">비밀글</p>
                    <% } %>
                    <p class="mb-2"><%= bbs.getUserID() %> | <%= bbs.getBbsDate()%></p>
                    <h2 class="content-block__heading"><%= bbs.getBbsTitle() %></h2>
                    <p class="content-block__copy"><%= bbsContent%></p>
                    <div class="col-12 mb-7">
                        <%
                            String directory = application.getRealPath("/upload/"+bbsID+"/");
                            File targetDir = new File(directory);
                            if (!targetDir.exists()) {
                                targetDir.mkdirs();
                            }
                                
                            String files[] = new File(directory).list();

                            if (files.length > 0) {
                        %>
                        <div class="mt-9">
                            <label class="label" for="">첨부 파일</label>
                            <%
                                for (String file : files) {
                                    // String downloadPath = request.getContextPath() + "/downloadAction?bbsID=" + bbsID + "&file=" + java.net.URLEncoder.encode(file, "utf-8");
                                    String downloadPath = request.getContextPath() + "/upload/" + bbsID + "/" + java.net.URLEncoder.encode(file, "utf-8");
                                    String deletePath = request.getContextPath() + "/actions/file-delete-action.jsp?bbsID=" + bbsID + "&file=" + java.net.URLEncoder.encode(file, "utf-8");
                            %>
                            <div>
                                <div class="d-inline-flex rounded layer-1 mb-4">
                                    <a class="file-uploader__uploaded-file pe-12"
                                        href="<%= downloadPath %>"><%= file %></a>
                                    <button class="button button--icon-only" data-bs-toggle="modal"
                                        data-bs-target="#fileDeletion">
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
                                </div>
                            </div>
                            <% } %>
                        </div>
                        <% } %>
                    </div>
                    <div class="form__footer">
                        <div class="button-group">
                            <a class="button button--primary" href="/bbs.jsp">글 목록</a>
                            <a class="button button--tertiary" href="update.jsp?bbsID=<%= bbsID %>">글 수정</a>
                            <button class="button button--tertiary" data-bs-toggle="modal"
                                data-bs-target="#bbsDeletion">글 삭제</button>
                            <!-- Modal -->
                            <div class="modal fade" id="bbsDeletion" tabindex="-1" aria-labelledby="bbsDeletionModal"
                                aria-hidden="true">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h1 class="modal-title fs-5" id="bbsDeletionModal">글 삭제 </h1>
                                        </div>
                                        <div class="modal-body"> 정말 이 글을 삭제하시겠습니까? 이 행동은 되돌릴 수 없습니다. </div>
                                        <div class="modal-footer">
                                            <button class="button button--secondary" type="button"
                                                data-bs-dismiss="modal">취소</button>
                                            <a class="button button--danger"
                                                href="/actions/delete-action.jsp?bbsID=<%= bbsID %>">삭제</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
    <script>
        const tooltipTriggerList = document.querySelectorAll('[data-bs-toggle="tooltip"]')
        const tooltipList = [...tooltipTriggerList].map(tooltipTriggerEl => new bootstrap.Tooltip(tooltipTriggerEl))
    </script>
</body>

</html>
