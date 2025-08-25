<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.util.Date"%>
<%@ page import="payment.*" %>

<%
    request.setCharacterEncoding("UTF-8");

    // reservation.jsp에서 전달받은 정보 추출
    String senderName = request.getParameter("senderName");
    String senderContact = request.getParameter("senderContact");
    String senderAddress = request.getParameter("senderAddress");  String receiverName = request.getParameter("receiverName");
    String receiverContact = request.getParameter("receiverContact");
    String receiverAddress = request.getParameter("receiverAddress");
    String productName = request.getParameter("productName");
    String productPrice = request.getParameter("productPrice");
    String packagingQuantity = request.getParameter("packagingQuantity");
    String packagingVolume = request.getParameter("packagingVolume");
    String optionalInstructions = request.getParameter("optionalInstructions");
    int totalFare = Integer.parseInt(request.getParameter("estimatedFare"));
    String paymentMethod = request.getParameter("paymentMethod");

    /* 결제금액 변경 - 시큐어 코딩 */
    // double[] boxPrices = new BoxPriceRetriever().getBoxPrices();
    // double price = boxPrices[Integer.parseInt(packagingVolume) - 1];
    // int totalFare = (int) (price * Integer.parseInt(packagingQuantity));
    
    PaymentHistoryDAO phd = new PaymentHistoryDAO();
    phd.addPaymentHistory(paymentMethod, totalFare);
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
                    <img src="/assets/pictograms/reliability.svg" width="80">
                    <h1 class="content-block__heading">택배 예약 완료</h1>
                    <h4 class="content-block__copy">표준 운임 비용 <%= totalFare %>원 결제 완료되었습니다.</h4>
                    <form class="form mt-10">
                        <div class="form__header">
                            <h3 class="form__heading">예약 정보</h3>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="bbsTitle">예약 번호</label>
                                <input class="field" type="text" name="bbsTitle" id="bbsTitle" maxlength="10"
                                    value="HR19879621354621987" readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="estimatedFare">결제 금액</label>
                                <input class="field" type="text" name="estimatedFare" id="estimatedFare" maxlength="10"
                                    value="<%= totalFare %>" readonly>
                            </div>
                        </div>
                        <div class="form__header">
                            <h3 class="form__heading">보내는 분</h3>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="senderName">이름</label>
                                <input class="field" type="text" name="senderName" id="senderName" maxlength="10"
                                    value="<%= senderName %>" readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="senderContact">연락처</label>
                                <input class="field" type="text" name="senderContact" id="senderContact" maxlength="13"
                                    value="<%= senderContact %>" readonly>
                            </div>
                            <div class="mb-10">
                                <label class="label" for="senderAddress">주소</label>
                                <input class="field" type="text" name="senderAddress" id="senderAddress" maxlength="100"
                                    value="<%= senderAddress %>" readonly>
                            </div>
                        </div>
                        <div class="form__header">
                            <h3 class="form__heading">받는 분</h3>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="receiverName">이름</label>
                                <input class="field" type="text" name="receiverName" id="receiverName" maxlength="100"
                                    value="<%= receiverName %>" readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="receiverContact">연락처</label>
                                <input class="field" type="text" name="receiverContact" id="receiverContact"
                                    maxlength="13" value="<%= receiverContact %>" readonly>
                            </div>
                            <div class="mb-10">
                                <label class="label" for="receiverAddress">주소</label>
                                <input class="field" type="text" name="receiverAddress" id="receiverAddress"
                                    maxlength="100" value="<%= receiverAddress %>" readonly>
                            </div>
                        </div>
                        <div class="form__header">
                            <h3 class="form__heading">상품 정보</h3>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="productName">상품명</label>
                                <input class="field" type="text" name="productName" id="productName" maxlength="100"
                                    value="<%= productName %>" readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="productPrice">상품 가격</label>
                                <input class="field" type="text" name="productPrice" id="productPrice" maxlength="100"
                                    value="<%= productPrice %>" readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="packagingQuantity">포장 수량</label>
                                <input class="field" type="text" name="packagingQuantity" id="packagingQuantity"
                                    maxlength="100" value="<%= packagingQuantity %>" readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="packagingVolume">부피</label>
                                <input class="field" type="text" name="packagingVolume" id="packagingVolume"
                                    maxlength="100" value="<%= packagingVolume %>" readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="optionalInstructions">특이사항 기재</label>
                                <input class="field" type="text" name="optionalInstructions" id="optionalInstructions"
                                    maxlength="100" value="<%= optionalInstructions %>" readonly>
                            </div>
                        </div>
                        <div class="form__footer">
                            <div class="button-group">
                                <a class="button button--primary" href="/reservation.jsp">다른 택배도 예약하기</a>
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