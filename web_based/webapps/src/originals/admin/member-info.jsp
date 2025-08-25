<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.PrintWriter" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="bbs.*" %>
<%@ page import="user.*" %>

<%
    int i = 1;
    ArrayList<User> listuser = new ArrayList<User>();
    listuser = new UserDAO().getList(i);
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
                    <h2 class="content-block__heading">회원 정보</h2>
                    <table class="structured-list">
                        <thead>
                            <tr>
                                <th>유저번호</th>
                                <th>아이디</th>
                                <th>이름</th>
                                <th>이메일</th>
                                <th>성별</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (User user : listuser) { %>
                            <tr>
                                <td><%= user.getID() %></td>
                                <td><%= user.getUserID() %></td>
                                <td><%= user.getUserName() %></td>
                                <td><%= user.getUserEmail() %></td>
                                <td><%= user.getUserGender() %></td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>