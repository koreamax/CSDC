<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.util.List" %>
<%@ page import="payment.*" %>

<% 
    List<PaymentHistory> paymentHistories = new PaymentHistoryDAO().getPaymentHistories();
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
                    <h2 class="content-block__heading">결제 내역</h2>
                    <table class="structured-list">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Payment Method</th>
                                <th>Amount</th>
                                <th>Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (PaymentHistory paymentHistory : paymentHistories) { %>
                            <tr>
                                <td><%= paymentHistory.getOrderId() %></td>
                                <td><%= paymentHistory.getPaymentMethod() %></td>
                                <td><%= paymentHistory.getAmount() %></td>
                                <td><%= paymentHistory.getDate() %></td>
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