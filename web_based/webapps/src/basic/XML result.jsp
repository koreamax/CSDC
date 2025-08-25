<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.io.PrintWriter" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.io.InputStream, java.io.ByteArrayInputStream" %>
<%@ page import="javax.xml.parsers.*, org.w3c.dom.*, java.io.*" %>
<%@ page import="java.nio.charset.StandardCharsets" %>

<%
request.setCharacterEncoding("UTF-8");
%>
<%
    String productName = "";
    String productPrice = "";
    String seller = "";
    String packagingVolume = "";
    String optionalInstructions = "";

    try {
      // XML 파서 준비
      DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
      DocumentBuilder builder = factory.newDocumentBuilder();
      
      
      // XML 파싱
      Document doc = builder.parse(new File("/home/nsr-testserver/share/nsr_content/web_based/webapps/src/basic/example Basic.xml"));
  
      // 원하는 데이터 추출
      productName = doc.getElementsByTagName("name").item(1).getTextContent();
      productPrice = doc.getElementsByTagName("price").item(0).getTextContent();
      seller = doc.getElementsByTagName("sell").item(0).getTextContent();
      packagingVolume = doc.getElementsByTagName("volume").item(0).getTextContent();
      optionalInstructions = doc.getElementsByTagName("instructions").item(0).getTextContent();
  
      if (productName.matches(".*[^a-zA-Z0-9 ].*")) {
        productName = "";
      }
      if (productPrice.matches(".*[^a-zA-Z0-9 ].*")) {
        productPrice = "";
      }
      if (seller.matches(".*[^a-zA-Z0-9 ].*")) {
        seller = "";
      }
      if (packagingVolume.matches(".*[^a-zA-Z0-9 ].*")) {
        packagingVolume = "";
      }
      if (optionalInstructions.matches(".*[^a-zA-Z0-9 ].*")) {
        optionalInstructions = "";
      }
     
     
    } catch (Exception e) {
    out.println("Error: " + e.getMessage());
    }
%>


<!DOCTYPE html>
<html lang="en">

<head>
  <style>
    .form-control {
      width: 300px; /* adjust as needed */
    }
  </style>
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Welcome Page</title>
  <link rel="stylesheet" href="css/Navbar.css">
  <link rel="stylesheet" href="css/WelcomePage.css">
</head>

<body>
  <div id="container">
    <h1>
      XML 외부 개체 참조
    </h1>

    <form action="XML_result.jsp" method="POST">
      <table class="table mb-9">
        <thead>
          <tr>
            <th>상품명</th>
            <th>금액</th>
            <th>판매자</th>
            <th>주의사항</th>
          </tr>
        </thead>
        <tbody>
          <tr>
              <td><%=productName%></td>
              <td><%=productPrice%></td>
              <td><%=seller%></td>
              <td><%=optionalInstructions%></td>
            </tr>
        </tbody>
      </table>
    </form>
  </div>
</body>

</html>