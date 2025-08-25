<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.PrintWriter" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="bbs.*" %>

<%
    String trackingNumber = request.getParameter("trackingNumber");
    trackingNumber = trackingNumber.replaceAll(" ", "&nbsp;");
    trackingNumber = trackingNumber.replaceAll("<", "&lt;");
    trackingNumber = trackingNumber.replaceAll(">", "&gt");
    trackingNumber = trackingNumber.replaceAll("\n", "<br>");
%>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body> <!-- 다운로드 받은곳이랑 바뀐곳  -->
    <jsp:include page="/components/header.jsp" />
    <section class="content-section">
        <div class="content-section__main">
            <div class="content-block--aside">
                <div class="content-block__main">
                    <h2 class="content-block__heading">배송 조회 결과</h2>
                    <div class="content-block__copy mb-7"> 운송장 번호 "<%= trackingNumber %>" 배송 완료되었습니다. </div>
                    <h3 class="mb-5">기본 정보</h3>
                    <div class="data-table-wrapper mb-9">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>상품명</th>
                                    <th>보내는 분</th>
                                    <th>받는 분</th>
                                    <th>운임</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>ABC 상품</td>
                                    <td>홍길동, 서울시 강남구</td>
                                    <td>김철수, 부산시 해운대구</td>
                                    <td>선불</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <h3 class="mb-5">배송 현황</h3>
                    <div class="data-table-wrapper">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>날짜</th>
                                    <th>시간</th>
                                    <th>배송 진행상황</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>2023년 05월 18일</td>
                                    <td>10:00</td>
                                    <td>접수 완료</td>
                                </tr>
                                <tr>
                                    <td>2023년 05월 18일</td>
                                    <td>13:30</td>
                                    <td>상차 완료</td>
                                </tr>
                                <tr>
                                    <td>2023년 05월 19일</td>
                                    <td>10:00</td>
                                    <td>이동 중</td>
                                </tr>
                                <tr>
                                    <td>2023년 05월 19일</td>
                                    <td>22:00</td>
                                    <td>목적지 부근 도착</td>
                                </tr>
                                <tr>
                                    <td>2023년 05월 20일</td>
                                    <td>10:15</td>
                                    <td>전달 완료</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div class="button-group">
                        <a class="button button--primary" href="delivery-tracking.jsp">다른 송장 조회하기</a>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>