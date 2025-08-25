<%@ page language="java" contentType="text/html; charset=utf-8" %>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <jsp:include page="/components/header.jsp" />
    <section class="content-section">
        <div class="content-section__main">
            <main class="content-block" id="main-content">
                <form class="content-block__main" action="/batch-reservation-result.jsp" method="post"
                    enctype="multipart/form-data">
                    <h2 class="content-block__heading">운송장 일괄 등록</h2>
                    <p class="content-block__copy">아래 예시와 같은 XML 문서를 업로드해주세요.</p>
                    <pre class="mt-5">&lt;reservation&gt;
  &lt;sender&gt;
    &lt;sell&gt;홍길동&lt;/sell&gt;
    &lt;contact&gt;010-1234-5678&lt;/contact&gt;
    &lt;address&gt;서울시 강남구&lt;/address&gt;
  &lt;/sender&gt;
  &lt;receiver&gt;
    &lt;name&gt;김철수&lt;/name&gt;
    &lt;contact&gt;010-9876-5432&lt;/contact&gt;
    &lt;address&gt;서울시 종로구&lt;/address&gt;
  &lt;/receiver&gt;
  &lt;product&gt;
    &lt;name&gt;휴대폰&lt;/name&gt;
    &lt;price&gt;5000&lt;/price&gt;
    &lt;quantity&gt;1&lt;/quantity&gt;
    &lt;volume&gt;0.5&lt;/volume&gt;
  &lt;/product&gt;
  &lt;instructions&gt;조심포장&lt;/instructions&gt;
&lt;/reservation&gt;</pre>
                    <div class="file__container mt-7">
                        <div class="form-item">
                            <p class="label">파일 업로드</p>
                            <input class="file-uploader__button--tertiary" type="file" name="xmlFile" id="xmlFile">
                        </div>
                    </div>
                    <div class="button-group">
                        <button class="button button--primary" type="submit">계속하기</button>
                        <button class="button button--secondary" type="reset">취소</button>
                    </div>
                </form>
            </main>
        </div>
    </section>
    <jsp:include page="/components/footer.jsp" />
</body>

</html>