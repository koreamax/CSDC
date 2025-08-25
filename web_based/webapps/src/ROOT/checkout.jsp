<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="payment.*" %>

<%
    request.setCharacterEncoding("UTF-8");

    // reservation.jsp에서 전달받은 정보 추출
    String senderName = request.getParameter("senderName");
    String senderContact = request.getParameter("senderContact");
    String senderAddress = request.getParameter("senderAddress");
    String receiverName = request.getParameter("receiverName");
    String receiverContact = request.getParameter("receiverContact");
    String receiverAddress = request.getParameter("receiverAddress");
    String productName = request.getParameter("productName");
    String productPrice = request.getParameter("productPrice");
    String packagingQuantity = request.getParameter("packagingQuantity");
    String packagingVolume = request.getParameter("packagingVolume");
    String optionalInstructions = request.getParameter("optionalInstructions");
    String totalFare = request.getParameter("estimatedFare");

    /* 결제금액 변경 - 시큐어 코딩 */
    // double[] boxPrices = new BoxPriceRetriever().getBoxPrices();
    // double price = boxPrices[Integer.parseInt(packagingVolume) - 1];
    // int totalFare = (int) (price * Integer.parseInt(packagingQuantity));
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
                    <h2 class="content-block__heading">선불 운임 결제</h2>
                    <form class="form" name="form" action="/checkout-result.jsp" method="post">
                        <div class="form__header">
                            <h3 class="form__heading">운임 상세정보</h3>
                            <div class="tile form__copy">
                                <img class="me-6" src="/assets/pictograms/delivery--truck.svg" width="48">
                                <span>표준 운임 - <%= totalFare %>원</span>
                            </div>
                        </div>
                        <div class="form__body">
                            <fieldset class="radio-button-group">
                                <h3 class="form__heading">결제 수단</h3>
                                <div class="radio-button">
                                    <input type="radio" name="paymentMethod" id="paymentMethod1" value="HyperPay"
                                        checked>
                                    <label for="paymentMethod1">하이퍼페이</label>
                                </div>
                                <div class="radio-button-group--horizontal tile mb-7">
                                    <div class="radio-button">
                                        <input type="radio" name="card" id="card1" checked>
                                        <label for="card1">
                                            <div class="card-example d-inline-flex align-items-center p-5"> 1234 5678
                                                **** **** </div>
                                        </label>
                                    </div>
                                    <div class="radio-button">
                                        <input type="radio" name="card" id="card2">
                                        <label for="card2">
                                            <div class="card-example-gray d-inline-flex align-items-center p-5"> 9876
                                                5432 **** ****</div>
                                        </label>
                                    </div>
                                </div>
                                <div class="radio-button">
                                    <input type="radio" name="paymentMethod" id="paymentMethod2" value="Card">
                                    <label for="paymentMethod2">일반 결제</label>
                                </div>
                            </fieldset>
                            <div>
                                <input type="hidden" name="senderName" value="<%= senderName %>">
                                <input type="hidden" name="senderContact" value="<%= senderContact %>">
                                <input type="hidden" name="senderAddress" value="<%= senderAddress %>">
                                <input type="hidden" name="receiverName" value="<%= receiverName %>">
                                <input type="hidden" name="receiverContact" value="<%= receiverContact %>">
                                <input type="hidden" name="receiverAddress" value="<%= receiverAddress %>">
                                <input type="hidden" name="productName" value="<%= productName %>">
                                <input type="hidden" name="productPrice" value="<%= productPrice %>">
                                <input type="hidden" name="packagingQuantity" value="<%= packagingQuantity %>">
                                <input type="hidden" name="packagingVolume" value="<%= packagingVolume %>">
                                <input type="hidden" name="optionalInstructions" value="<%= optionalInstructions %>">
                                <input type="hidden" name="estimatedFare" value="<%= totalFare %>">
                            </div>
                        </div>
                        <div class="form__footer">
                            <div class="button-group">
                                <input class="button button--primary" type="submit" value="<%= totalFare %>원 결제하기">
                                <a class="button button--secondary" href="/reservation.jsp">취소</a>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>