<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.PrintWriter" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="bbs.*" %>

<%
    ArrayList<Bbs> listBbs = new ArrayList<Bbs>();
    listBbs = new BbsDAO().getList(1);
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
                    <h2 class="content-block__heading">1:1 문의</h2>
                    <form class="search" action="/search-bbs.jsp" method="get">
                        <img class="icon icon--search">
                        <input class="field" type="text" name="searchKeyword" id="searchKeyword"
                            placeholder="1:1 문의 검색하기">
                    </form>
                    <a class="button button--primary mt-9" href="write.jsp">
                        <span>글쓰기</span>
                        <img class="icon icon--edit">
                    </a>
                    <div class="vstack mt-5">
                        <% for (Bbs bbs : listBbs) { %>
                        <a class="tile tile--clickable" href="view.jsp?bbsID=<%= bbs.getBbsID() %>">
                            <div>
                                <% if (bbs.getIsPrivate()) { %>
                                <p class="tile__eyebrow">비밀글</p>
                                <% } // end if %>
                                <h3 class="tile__title"><%= bbs.getBbsTitle() %></h3>
                            </div>
                            <div class="tile__bottom-row">
                                <div class="tile__copy">
                                    <p class="tile__author">
                                        <img class="icon icon--user">
                                        <span><%=bbs.getUserID()%></span>
                                    </p>
                                    <p class="tile__date">
                                        <img class="icon icon--calendar">
                                        <span><%=bbs.getBbsDate()%></span>
                                    </p>
                                </div>
                                <div class="tile__link">
                                    <img class="icon icon--arrow--up-right">
                                </div>
                            </div>
                        </a>
                        <% } // end for %>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>