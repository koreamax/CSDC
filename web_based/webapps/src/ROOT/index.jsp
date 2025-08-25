<%@ page language="java" contentType="text/html; charset=utf-8" %>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <jsp:include page="/components/header.jsp" />
    <section class="lead-space-wrapper" data-theme="dark" data-src="/assets/images/hero-img.jpg">
        <section class="lead-space lead-space--super">
            <div class="lead-space__header">
                <h1 class="lead-space__heading">HYPERJUMP<br>EXPRESS</h1>
            </div>
            <div class="lead-space__footer">
                <p class="lead-space__copy">차원을 넘는 배송.</p>
                <a class="button button--tertiary" href="/about.jsp">
                    <span>더 알아보기</span>
                    <img class="icon icon--arrow--up-right">
                </a>
            </div>
        </section>
    </section>
    <div class="layer-01 py-1">
        <section class="content-section">
            <div class="content-section__aside">
                <h5 class="content-section__heading">배송 조회</h5>
            </div>
            <div class="content-section__main">
                <form class="search search--xl" action="/delivery-tracking-result.jsp" method="get">
                    <img class="icon icon--search">
                    <input class="field" type="search" name="trackingNumber" id="trackingNumber"
                        placeholder="운송장 번호를 입력해주세요">
                </form>
            </div>
        </section>
    </div>
    <section class="content-section">
        <div class="content-section__aside mt-10">
            <h5 class="content-section__heading pt-7">서비스</h5>
            <a class="button button--tertiary mt-5" href="/services.jsp">
                <span>더 알아보기</span>
                <img class="icon icon--arrow--up-right">
            </a>
        </div>
        <div class="content-section__main">
            <div class="content-block">
                <div class="content-block__main">
                    <div class="content-item-horizontal--thumbnail">
                        <h4 class="content-item__heading">정확하고 신속한 배송을 실현합니다</h4>
                        <p class="content-item__copy">우리는 최첨단 기술과 철저한 운영 시스템을 바탕으로 정확하고 신속한 배송을 실현합니다. 경험이 풍부한 전문 운송 인력과
                            최신화된 차량, 안전한 포장 시스템을 갖추고 있어 고객의 소중한 물품을 신속하고 안전하게 전달합니다.</p>
                        <div class="content-item__image">
                            <img src="/assets/images/drone.jpg" alt="drone">
                        </div>
                    </div>
                    <div class="content-item-horizontal--thumbnail">
                        <h4 class="content-item__heading">차별화된 메타버스 아이템 배송 서비스를 제공합니다</h4>
                        <p class="content-item__copy">기존의 배송 서비스를 넘어 우리는 메타버스 커뮤니티의 회원들이 보다 편리하게 아이템을 주고받을 수 있도록 합니다. 가상
                            현실 게임 아이템, 가상 도구, 디지털 예술품 등 메타버스에서 사용되는 다양한 아이템들을 신속하고 안전하게 배송하여 고객들의 만족을 높이고 있습니다.</p>
                        <div class="content-item__image">
                            <img src="/assets/images/woman_technology.jpg" alt="woman_technology">
                        </div>
                    </div>
                    <div class="content-item-horizontal--thumbnail">
                        <h4 class="content-item__heading">항상 환경을 생각합니다</h4>
                        <p class="content-item__copy">환경 보호는 우리의 핵심 가치 중 하나입니다. 우리는 탄소 배출을 최소화하기 위해 친환경 연료를 사용하고, 운송 경로를
                            최적화하여 효율적인 운송을 실현합니다. 또한, 재활용과 폐기물 관리에도 신경을 쓰며, 지속 가능한 자원 관리에 기여합니다.</p>
                        <div class="content-item__image">
                            <img src="/assets/images/forest.jpg" alt="forest">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>