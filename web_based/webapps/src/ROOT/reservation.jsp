<%@ page language="java" contentType="text/html; charset=utf-8" %>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <jsp:include page="/components/header.jsp" />
    <section class="content-section">
        <div class="content-section__main">
            <div class="content-block content-block--aside">
                <div class="content-block__main">
                    <h2 class="content-block__heading">택배 예약</h2>
                    <form class="form" action="/checkout.jsp" method="post">
                        <div class="form__header">
                            <h3 class="form__heading">보내시는 분</h3>
                            <p class="form__copy">보내시는 고객님의 정보를 정확하게 입력해주세요.</p>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="senderName">이름</label>
                                <input class="field" type="text" name="senderName" id="senderName" maxlength="10"
                                    placeholder="홍길동" autofocus>
                            </div>
                            <div class="text-input">
                                <label class="label" for="senderContact">연락처</label>
                                <input class="field" type="text" name="senderContact" id="senderContact" maxlength="13"
                                    placeholder="010-1234-5678">
                            </div>
                            <div class="text-input">
                                <label class="label" for="senderAddress">주소</label>
                                <input class="field" type="text" name="senderAddress" id="senderAddress"
                                    maxlength="100">
                            </div>
                        </div>
                        <div class="form__header mt-10">
                            <h3 class="form__heading">받는 분</h3>
                            <p class="form__copy">받으시는 고객님의 정보를 정확하게 입력해주세요.</p>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="receiverName">이름</label>
                                <input class="field" type="text" name="receiverName" id="receiverName" maxlength="100"
                                    placeholder="김철수">
                            </div>
                            <div class="text-input">
                                <label class="label" for="receiverContact">연락처</label>
                                <input class="field" type="text" name="receiverContact" id="receiverContact"
                                    maxlength="13" placeholder="010-9876-5432">
                            </div>
                            <div class="text-input">
                                <label class="label" for="receiverAddress">주소</label>
                                <input class="field" type="text" name="receiverAddress" id="receiverAddress"
                                    maxlength="100">
                            </div>
                        </div>
                        <div class="form__header mt-10">
                            <h3 class="form__heading">상품 정보</h3>
                            <p class="form__copy">상품정보를 정확하게 입력해주세요.</p>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="productName">상품명</label>
                                <input class="field" type="text" name="productName" id="productName" maxlength="100">
                            </div>
                            <div class="text-input">
                                <label class="label" for="productPrice">상품 가격</label>
                                <input class="field" type="text" name="productPrice" id="productPrice" maxlength="100">
                            </div>
                            <div class="text-input">
                                <label class="label" for="packagingQuantity">포장 수량</label>
                                <input class="field" type="number" name="packagingQuantity" id="packagingQuantity"
                                    min="1" value="1" onchange="updateEstimatedFare()">
                            </div>
                            <fieldset class="radio-button-group">
                                <legend class="label">부피</legend>
                                <div class="radio-button">
                                    <input type="radio" name="packagingVolume" id="box1" value="1"
                                        onchange="updateEstimatedFare()" checked>
                                    <label for="box1">1호 (20cm x 20cm x 10cm)</label>
                                </div>
                                <div class="radio-button">
                                    <input type="radio" name="packagingVolume" id="box2" value="2"
                                        onchange="updateEstimatedFare()">
                                    <label for="box2">2호 (30cm x 30cm x 15cm)</label>
                                </div>
                                <div class="radio-button">
                                    <input type="radio" name="packagingVolume" id="box3" value="3"
                                        onchange="updateEstimatedFare()">
                                    <label for="box3">3호 (40cm x 40cm x 20cm)</label>
                                </div>
                                <div class="radio-button">
                                    <input type="radio" name="packagingVolume" id="box4" value="4"
                                        onchange="updateEstimatedFare()">
                                    <label for="box4">4호 (50cm x 40cm x 30cm)</label>
                                </div>
                                <div class="radio-button">
                                    <input type="radio" name="packagingVolume" id="box5" value="5"
                                        onchange="updateEstimatedFare()">
                                    <label for="box5">5호 (60cm x 40cm x 40cm)</label>
                                </div>
                                <div class="radio-button">
                                    <input type="radio" name="packagingVolume" id="box6" value="6"
                                        onchange="updateEstimatedFare()">
                                    <label for="box6">6호 (70cm x 50cm x 40cm)</label>
                                </div>
                                <div class="radio-button">
                                    <input type="radio" name="packagingVolume" id="box7" value="7"
                                        onchange="updateEstimatedFare()">
                                    <label for="box7">7호 (80cm x 60cm x 40cm)</label>
                                </div>
                            </fieldset>
                            <div class="text-input">
                                <label class="label" for="estimatedFare">예상 운임</label>
                                <input class="field" type="text" name="estimatedFare" id="estimatedFare" maxlength="100"
                                    value="3000" readonly>
                            </div>
                            <fieldset class="radio-button-group radio-button-group--horizontal">
                                <legend class="label">운임 결제방식</legend>
                                <div class="radio-button">
                                    <input type="radio" name="checkout" id="checkout1" checked>
                                    <label for="checkout1">선불</label>
                                </div>
                                <div class="radio-button">
                                    <input type="radio" name="checkout" id="checkout2">
                                    <label for="checkout2">착불</label>
                                </div>
                            </fieldset>
                            <div class="text-area">
                                <label class="label" for="optionalInstructions">특이사항 기재</label>
                                <textarea class="field" name="optionalInstructions" id="optionalInstructions" cols="30"
                                    rows="10" maxlength="100"></textarea>
                            </div>
                        </div>
                        <div class="form__footer">
                            <div class="button-group">
                                <input type="submit" value="계속하기" class="button button--primary">
                            </div>
                        </div>
                    </form>
                </div>
                <div class="content-block__aside">
                    <p class="content-block__copy">여러 운송장을 한번에 등록해야 하나요?</p>
                    <a class="button button--tertiary mb-9" href="batch-reservation.jsp">
                        <span>운송장 일괄 등록</span>
                        <img class="icon icon--arrow--up-right">
                    </a>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
    <script>
        function updateEstimatedFare() {
            var selectedBox = document.querySelector("input[name='packagingVolume']:checked");
            var packagingQuantity = parseInt(document.getElementById("packagingQuantity").value);
            if (selectedBox && packagingQuantity) {
                var boxValue = parseInt(selectedBox.value);
                var basePrice = 3000;
                var additionalPrice = (boxValue - 1) * 500;
                var totalFare = (basePrice + additionalPrice) * packagingQuantity;
                document.getElementById("estimatedFare").setAttribute("value", totalFare);
            }
        }

        function decreasePackagingQuantity() {
            var packagingQuantityInput = document.getElementById("packagingQuantity");
            var packagingQuantity = parseInt(packagingQuantityInput.value);
            if (packagingQuantity > 1) {
                packagingQuantity--;
                packagingQuantityInput.value = packagingQuantity;
                updateEstimatedFare();
            }
        }

        function increasePackagingQuantity() {
            var packagingQuantityInput = document.getElementById("packagingQuantity");
            var packagingQuantity = parseInt(packagingQuantityInput.value);
            packagingQuantity++;
            packagingQuantityInput.value = packagingQuantity;
            updateEstimatedFare();
        }
    </script>
</body>

</html>