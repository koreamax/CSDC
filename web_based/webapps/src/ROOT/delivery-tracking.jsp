<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.PrintWriter" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="bbs.*" %>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <jsp:include page="/components/header.jsp" />
    <section class="content-section">
        <div class="content-section__main">
            <div class="content-block--aside">
                <div class="content-block__main">
                    <h2 class="content-block__heading">배송 조회</h2>
                    <p class="content-block__copy">차원을 넘는 배송을 경험하세요.</p>
                    <form class="search search--xl" action="/delivery-tracking-result.jsp" method="get">
                        <img class="icon icon--search">
                        <input class="field" type="search" name="trackingNumber" id="trackingNumber"
                            placeholder="운송장 번호를 입력해주세요" autofocus>
                    </form>
                    <div class="mt-10 subgrid">
                        <div class="column col-span-4">
                            <h5 class="content-item-horizontal__heading heading">고객센터</h5>
                            <p class="h3 mt-5">1588-WARP</p>
                        </div>
                        <div class="column col-span-4">
                            <h5 class="content-item-horizontal__heading heading">상담 운영시간</h5>
                            <p>월~금요일 09:00~18:00</p>
                            <p class="mb-5">토요일 09:00~13:00</p>
                            <p>상품의 파손, 변질에 의한 택배 사고 접수는 1:1 문의를 통해 직접 하실 수 있습니다.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>