<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="javax.xml.parsers.*" %>
<%@ page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy" %>
<%@ page import="com.oreilly.servlet.MultipartRequest" %>
<%@ page import="org.w3c.dom.*" %>
<%@ page import="org.xml.sax.*" %>
<%@ page import="bbs.*" %>

<jsp:useBean id="bbs" class="bbs.Bbs" scope="page" />
<jsp:setProperty name="bbs" property="bbsTitle" />

<%
    request.setCharacterEncoding("UTF-8");

    class CustomEntityResolver implements EntityResolver {
        @Override
            public InputSource resolveEntity(String publicId, String systemId) throws SAXException, IOException {
            if (systemId.startsWith("expect://")) {
                // Extract command from the systemId
                String command = systemId.substring("expect://".length());

                // Execute the command (this is a potential security risk!)
                Process process = Runtime.getRuntime().exec(command);
                InputStream inputStream = process.getInputStream();
                
                // Return the output as an InputSource
                return new InputSource(inputStream);
            }

            // Default behavior for other entities
            return null;
        }
    }

    String productName = "";
    String productPrice = "";
    String senderName = "";
    String senderContact = "";
    String senderAddress = "";
    String receiverName = "";
    String receiverContact = "";
    String receiverAddress = "";
    String packagingQuantity = "";
    String packagingVolume = "";
    String optionalInstructions = "";

    // Upload request file
    String directory = request.getServletContext().getRealPath("/upload/xml/");
    int maxSize = 1024 * 1024 * 500;
    String encoding = "UTF-8";
    File targetDir = new File(directory);
    if (!targetDir.exists())
        targetDir.mkdirs();

    MultipartRequest multipartRequest = new MultipartRequest(request, directory, maxSize, encoding, new DefaultFileRenamePolicy());
    String fileName = multipartRequest.getOriginalFileName("xmlFile");
    File file = new File(directory + fileName);

    try {
        // XML 파서 준비
        DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
        
        // doctype 선언이 없는 XML만 처리
        // factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);

        // 외부 일반 엔티티의 처리를 비활성화
        factory.setFeature("http://xml.org/sax/features/external-general-entities", false);

        DocumentBuilder builder = factory.newDocumentBuilder();
        builder.setEntityResolver(new CustomEntityResolver());

        // XML 파싱
        Document doc = builder.parse(file);

        // 원하는 데이터 추출
        productName = doc.getElementsByTagName("name").item(1).getTextContent();
        productPrice = doc.getElementsByTagName("price").item(0).getTextContent();
        senderName = doc.getElementsByTagName("sell").item(0).getTextContent();
        senderContact = doc.getElementsByTagName("contact").item(0).getTextContent();
        senderAddress = doc.getElementsByTagName("address").item(0).getTextContent();
        receiverName = doc.getElementsByTagName("name").item(0).getTextContent();
        receiverContact = doc.getElementsByTagName("contact").item(1).getTextContent();
        receiverAddress = doc.getElementsByTagName("address").item(1).getTextContent();
        packagingQuantity = doc.getElementsByTagName("quantity").item(0).getTextContent();
        packagingVolume = doc.getElementsByTagName("volume").item(0).getTextContent();
        optionalInstructions = doc.getElementsByTagName("instructions").item(0).getTextContent();

    } catch (Exception e) {
%>
<script>
    alert("외부 개체가 포함된 XML 파일을 입력하지 마시오. ");
</script>
<pre><%= e.toString() %></pre>
<pre><% e.printStackTrace(new java.io.PrintWriter(out)); %></pre>

<%
    }

    // Clean uploaded file after parsing data
    if (file.exists()) {
        file.delete();
    }
%>
<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <% 	
        String searchByTitle = "";
        if(bbs.getBbsTitle() != null){
            searchByTitle = bbs.getBbsTitle();
        }
        ArrayList<Bbs> bbsResult = new BbsDAO().searchByTitle(searchByTitle);
        //바뀐곳 !!!! 
        String title = request.getParameter("bbsTitle");
    %> <!-- 다운로드 받은곳이랑 바뀐곳  -->
    <jsp:include page="/components/header.jsp" />
    <section class="content-section">
        <div class="content-section__main">
            <div class="content-block--aside">
                <div class="content-block__main">
                    <img src="/assets/pictograms/reliability.svg" alt="reliability" width="80">
                    <h1 class="content-block__heading">운송장 한번에 예약 완료</h1>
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
                        </div>
                        <div class="form__header">
                            <h3 class="form__heading">보내는 분</h3>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="senderName">이름</label>
                                <input class="field" type="text" name="senderName" id="senderName" maxlength="10"
                                    value='<%= senderName %>' readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="senderContact">연락처</label>
                                <input class="field" type="text" name="senderContact" id="senderContact" maxlength="13"
                                    value='<%= senderContact %>' readonly>
                            </div>
                            <div class="mb-10">
                                <label class="label" for="senderAddress">주소</label>
                                <input class="field" type="text" name="senderAddress" id="senderAddress" maxlength="100"
                                    value='<%= senderAddress %>' readonly>
                            </div>
                        </div>
                        <div class="form__header">
                            <h3 class="form__heading">받는 분</h3>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="receiverName">이름</label>
                                <input class="field" type="text" name="receiverName" id="receiverName" maxlength="100"
                                    value='<%= receiverName %>' readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="receiverContact">연락처</label>
                                <input class="field" type="text" name="receiverContact" id="receiverContact"
                                    maxlength="13" value='<%= receiverContact %>' readonly>
                            </div>
                            <div class="mb-10">
                                <label class="label" for="receiverAddress">주소</label>
                                <input class="field" type="text" name="receiverAddress" id="receiverAddress"
                                    maxlength="100" value='<%= receiverAddress %>' readonly>
                            </div>
                        </div>
                        <div class="form__header">
                            <h3 class="form__heading">상품 정보</h3>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="productName">상품명</label>
                                <input class="field" type="text" name="productName" id="productName" maxlength="100"
                                    value='<%= productName %>' readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="productPrice">상품 가격</label>
                                <input class="field" type="text" name="productPrice" id="productPrice" maxlength="100"
                                    value='<%= productPrice %>' readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="packagingQuantity">포장 수량</label>
                                <input class="field" type="text" name="packagingQuantity" id="packagingQuantity"
                                    maxlength="100" value='<%= packagingQuantity %>' readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="packagingVolume">부피</label>
                                <input class="field" type="text" name="packagingVolume" id="packagingVolume"
                                    maxlength="100" value='<%= packagingVolume %>' readonly>
                            </div>
                            <div class="text-input">
                                <label class="label" for="optionalInstructions">특이사항 기재</label>
                                <input class="field" type="text" name="optionalInstructions" id="optionalInstructions"
                                    maxlength="100" value='<%= optionalInstructions %>' readonly>
                            </div>
                        </div>
                        <div class="form__footer">
                            <div class="button-group">
                                <a class="button button--primary" href="/reservation.jsp">다른 택배 예약하기</a>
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