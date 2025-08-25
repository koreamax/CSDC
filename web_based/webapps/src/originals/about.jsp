<%@ page language="java" contentType="text/html; charset=utf-8" %>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <jsp:include page="/components/header.jsp" />
    <section class="lead-space-wrapper worm-hole" data-theme="dark">
        <section class="lead-space lead-space--super">
            <div class="lead-space__header">
                <h1 class="lead-space__heading">HYPERJUMP<br>EXPRESS</h1>
            </div>
            <div class="lead-space__footer">
                <p class="lead-space__copy">차원을 넘는 배송.</p>
            </div>
        </section>
    </section>
    <section class="content-section">
        <div class="content-section__main">
            <div class="content-block">
                <div class="content-block__main">
                    <h2 class="content-block__heading">회사 소개</h2>
                    <p class="content-block__copy">저희 택배 회사는 2005년에 설립된 물류 전문 기업으로, 고객들에게 안전하고 신속한 배송 서비스를 제공하기 위해 최선을
                        다하고 있습니다. 우리는 국내 및 국제 배송을 통해 고객들의 다양한 배송 요구에 부응하며, 더불어 환경 보호와 지속 가능한 미래를 위한 노력에도 앞장서고 있습니다.</p>
                    <div class="row">
                        <div class="col-12 col-lg-6 pt-5">
                            <h2 class="heading">비전</h2>
                            <p>저희의 비전은 "환경 친화적인 물류 서비스를 통해 지속 가능한 미래를 창조하는 것"입니다. 우리는 환경 보호를 중요한 가치로 여기고, 친환경적인 물류 시스템을
                                구축하여 탄소 배출을 최소화하고 자원을 효율적으로 활용합니다. 우리의 목표는 고객들에게 우수한 서비스를 제공하는 동시에 지속 가능한 미래를 위한 책임 있는
                                기업으로 성장하는 것입니다.</p>
                        </div>
                        <div class="col-12 col-lg-6 pt-5 pb-7">
                            <div class="ratio ratio-16x9">
                                <img src="/assets/images/truck.jpg" alt="truck">
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-12 col-lg-4 py-5">
                            <h3 class="heading">환경을 위한 노력</h3>
                            <p>우리는 탄소 배출을 줄이기 위해 지속적으로 노력하고 있습니다. 최근 3년간 우리의 노력으로 인해 탄소 배출량을 30% 이상 감소시켰습니다. 우리의 차량은 친환경
                                연료를 사용하고 있으며, 경영 시스템을 통해 운송 경로를 최적화하여 효율적인 운송을 실현하고 있습니다.</p>
                        </div>
                        <div class="col-12 col-lg-4 py-5">
                            <h3 class="heading">재활용 및 폐기물 관리</h3>
                            <p>우리는 재활용과 폐기물 관리를 철저히 실시하고 있습니다. 지난 해에는 총 폐기물 중 80%를 재활용하고 있으며, 폐기물 처리 과정에서의 환경 오염을 최소화하기
                                위해 철저한 관리를 실시하고 있습니다.</p>
                        </div>
                        <div class="col-12 col-lg-4 py-5">
                            <h3 class="heading">혁신과 기술 개발</h3>
                            <p>우리는 혁신과 기술 개발을 통해 친환경적인 물류 시스템을 구축하고 있습니다. 최근 도입한 자동화 시스템과 인공지능 기술은 우리의 작업 효율성을 대폭
                                향상시켰습니다. 이로써, 운송 경로의 최적화와 차량의 적재율을 최대화하여 탄소 배출을 줄이는 데 성공했습니다.</p>
                        </div>
                        <div class="col-12 col-lg-6 pt-5 pb-7">
                            <div class="ratio ratio-16x9">
                                <img src="/assets/images/train.jpg" alt="train">
                            </div>
                        </div>
                        <div class="col-12 col-lg-6 py-5">
                            <h2 class="heading">고객 후기와 인증</h2>
                            <h3 class="heading">메타버스산업 추천 택배 서비스 부문 3년 연속 1위</h3>
                            <p>저희 회사는 메타버스산업 추천 택배 서비스 부문에서 3년 연속(2021-2023) 1위로 선정되었습니다.</p>
                            <p class="mb-5">고객들로부터는 신속한 배송, 정확한 배송 정보 제공, 친절한 고객 서비스 등을 칭찬받고 있습니다. 고객들의 신뢰를 얻기 위해 끊임없이
                                노력하고, 고객의 의견을 수렴하여 서비스의 개선을 지속적으로 진행하고 있습니다.</p>
                            <h3 class="heading">품질 인증</h3>
                            <p>저희 회사는 환경 보호와 물류 품질에 대한 높은 표준을 충족하고 있음을 증명하기 위해 다양한 인증서를 보유하고 있습니다. vISO 14001 인증을 획득하여
                                환경 경영 체계를 운영하고 있으며, vISO 9001 인증을 통해 고품질의 물류 서비스를 제공하고 있음을 인정받고 있습니다.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>