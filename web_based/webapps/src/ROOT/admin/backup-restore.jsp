<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.*"%>
<%@ page import="java.util.List" %>
<%@ page import="filebackup.*" %>

<% 
    FileListGenerator fileListGenerator = new FileListGenerator();
    List<FileStatus> fileStatusList = fileListGenerator.getJspAndJavaFiles();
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
                    <h2 class="content-block__heading">코드 백업 및 복원</h2>
                    <table class="structured-list">
                        <thead>
                            <tr>
                                <th>이름</th>
                                <th>상태</th>
                                <th>백업</th>
                                <th>복원</th>
                                <th>초기화</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (FileStatus fileStatus : fileStatusList) { %>
                            <tr>
                                <td style="width: auto;"><%= fileStatus.getRelativePath() %></td>
                                <td>
                                    <% if (fileStatus.isDifferentFromOriginal()) { %>
                                    <div class="status-light status-light--negative">수정됨</div>
                                    <% } else { %>
                                    <div class="status-light status-light--positive">원본</div>
                                    <% } %>
                                </td>
                                <td>
                                    <button class="button button--icon-only" type="button" data-bs-toggle="modal"
                                        data-bs-target="#backup<%= fileStatus.getRelativePath() %>"
                                        data-tooltip="코드 백업">
                                        <img class="icon icon--update-now">
                                    </button>
                                    <!-- modal -->
                                    <div class="modal fade" id="backup<%= fileStatus.getRelativePath() %>"
                                        tabindex="-1" aria-labelledby="backupModal" aria-hidden="true">
                                        <div class="modal-dialog">
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <div class="modal-label">파일 백업</div>
                                                    <h1 class="modal-title fs-5" id="backupModal">
                                                        "<%= fileStatus.getRelativePath() %>"</h1>
                                                    <button class="modal-close" type="button"
                                                        data-bs-dismiss="modal" aria-label="Close">
                                                </div>
                                                <div class="modal-body">이 파일을 백업하시겠습니까? 기존 백업본은 삭제됩니다.</div>
                                                <div class="modal-footer">
                                                    <form class="w-100" method="post" action="/filebackup">
                                                        <input type="hidden" name="method" value="backup">
                                                        <input type="hidden" name="file"
                                                            value="<%= fileStatus.getRelativePath() %>">
                                                        <div class="d-flex gap-2 mx-auto w-100">
                                                            <button class="button button--secondary w-100"
                                                                type="button" data-bs-dismiss="modal">취소</button>
                                                            <button class="button button--primary w-100"
                                                                type="submit">백업</button>
                                                        </div>
                                                    </form>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- modal ends -->
                                </td>
                                <td>
                                    <% if (fileStatus.isBackupAvailable() && !fileStatus.isDifferentFromBackup()) { %>
                                    <button class="button button--icon-only" type="button" data-bs-tooltip="tooltip"
                                        data-tooltip="현재 백업본과 일치">
                                        <img class="icon icon--reset" style="opacity: 0.25">
                                    </button>
                                    <% } else if (fileStatus.isBackupAvailable() && fileStatus.isDifferentFromBackup()) { %>
                                    <button class="button button--icon-only" type="button" data-bs-toggle="modal"
                                        data-bs-target="#restoreFromBackup<%= fileStatus.getRelativePath() %>"
                                        data-tooltip="코드 복원">
                                        <img class="icon icon--reset">
                                    </button>
                                    <!-- modal -->
                                    <div class="modal fade"
                                        id="restoreFromBackup<%= fileStatus.getRelativePath() %>" tabindex="-1"
                                        aria-labelledby="restoreFromBackupModal" aria-hidden="true">
                                        <div class="modal-dialog">
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <div class="modal-label">백업 복원</div>
                                                    <h1 class="modal-title fs-5" id="restoreFromBackupModal">
                                                        "<%= fileStatus.getRelativePath() %>"</h1>
                                                    <button class="modal-close" type="button"
                                                        data-bs-dismiss="modal" aria-label="Close">
                                                </div>
                                                <div class="modal-body"> 이 작업은
                                                    "<%= fileStatus.getRelativePath() %>"을 백업된 파일로 복원합니다. 현재 작업 중인
                                                    내용은 삭제됩니다. </div>
                                                <div class="modal-footer">
                                                    <form method="post" action="/filebackup" class="w-100">
                                                        <input type="hidden" name="method"
                                                            value="restoreFromBackup">
                                                        <input type="hidden" name="file"
                                                            value="<%= fileStatus.getRelativePath() %>">
                                                        <div class="d-flex gap-2 mx-auto w-100">
                                                            <button type="button"
                                                                class="button button--secondary w-100"
                                                                data-bs-dismiss="modal">취소</button>
                                                            <button type="submit"
                                                                class="button button--primary w-100">복원</button>
                                                        </div>
                                                    </form>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- modal ends -->
                                    <% } %>
                                </td>
                                <td>
                                    <% if (fileStatus.isOriginalAvailable() && !fileStatus.isDifferentFromOriginal()) { %>
                                    <button class="button button--icon-only" type="button" data-tooltip="원본과 일치">
                                        <img class="icon icon--clean" style="opacity: 0.25;">
                                    </button>
                                    <% } else if (fileStatus.isOriginalAvailable() && fileStatus.isDifferentFromOriginal()) { %>
                                    <button class="button button--icon-only" type="button" data-bs-toggle="modal"
                                        data-bs-target="#restoreFromOriginal<%= fileStatus.getRelativePath() %>"
                                        data-tooltip="원본으로 초기화">
                                        <img class="icon icon--clean">
                                    </button>
                                    <!-- modal -->
                                    <div class="modal fade"
                                        id="restoreFromOriginal<%= fileStatus.getRelativePath() %>" tabindex="-1"
                                        aria-labelledby="restoreFromOriginalModal" aria-hidden="true">
                                        <div class="modal-dialog">
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <div class="modal-label">원본으로 재설정</div>
                                                    <h1 class="modal-title fs-5" id="restoreFromOriginalModal">
                                                        "<%= fileStatus.getRelativePath() %>" </h1>
                                                    <button type="button" class="modal-close"
                                                        data-bs-dismiss="modal" aria-label="Close">
                                                    </button>
                                                </div>
                                                <div class="modal-body"> 이 작업은
                                                    "<%= fileStatus.getRelativePath() %>"을 원본으로 재설정합니다. 백업본은 삭제되지
                                                    않습니다. </div>
                                                <div class="modal-footer">
                                                    <form method="post" action="/filebackup" class="w-100">
                                                        <input type="hidden" name="method"
                                                            value="restoreFromOriginal">
                                                        <input type="hidden" name="file"
                                                            value="<%= fileStatus.getRelativePath() %>">
                                                        <div class="d-flex gap-2 mx-auto w-100">
                                                            <button type="button"
                                                                class="button button--secondary w-100"
                                                                data-bs-dismiss="modal">취소</button>
                                                            <button type="submit"
                                                                class="button button--danger w-100">재설정</button>
                                                        </div>
                                                    </form>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- modal ends -->
                                    <% } %>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
    <script>
        const tooltipTriggerList = document.querySelectorAll('[data-tooltip]')
        const tooltipList = [...tooltipTriggerList].map(tooltipTriggerEl => new bootstrap.Tooltip(tooltipTriggerEl))

        function restoreFile(filePath) {
            var confirmed = confirm('파일을 복구하시겠습니까?');
            if (confirmed) {
                var xhr = new XMLHttpRequest();
                xhr.open('POST', '/restore', true);
                xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
                xhr.onreadystatechange = function () {
                    if (xhr.readyState === XMLHttpRequest.DONE && xhr.status === 200) {
                        alert('파일 복구가 완료되었습니다.');
                    }
                };
                xhr.send('filePath=' + encodeURIComponent(filePath));
            }
        }
    </script>
</body>