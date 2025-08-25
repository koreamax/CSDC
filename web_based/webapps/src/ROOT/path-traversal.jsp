<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.*" %>

<%
    String sDir      = "";
    String sFileName = "";
    String sFilePath = "";
    String sLine     = "";
    String sText     = "";

    String dpath="/home/nsr-testserver/share/nsr_content/web_based/webapps/src/ROOT/";

    try {
        if (request.getParameter("File") != null) {
            sFilePath = request.getParameter("File");   
        }
        
        String FP = dpath + sFilePath;

        // 파일읽기
        FileReader fr = new FileReader(FP); // 읽기객체생성.
        BufferedReader br = new BufferedReader(fr); // 버퍼객체생성.

        // 버퍼객체에 들어간 파일을 라인단위로 읽어내기
        while ((sLine = br.readLine()) != null) { 
            out.println(sLine + "<br/>");
            sText = sText + sLine + "\n"; 
        }

    } catch(Exception e) {
        e.printStackTrace();
    }
%>