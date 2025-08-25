<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.*" %>

<%
    String fileName = "";
    String bbsID = "";
    String directory = "";
%>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <%
        try {
            if (request.getParameter("file") != null) {
                fileName = request.getParameter("file");   
            }
            if (request.getParameter("bbsID") != null) {
                bbsID = request.getParameter("bbsID");   
            }
            directory = request.getServletContext().getRealPath("/upload/" + bbsID + "/");        
            File file = new File(directory + fileName);
            
            if (file.exists()) {
                file.delete();
            }
        
            PrintWriter script = response.getWriter();
            script.println("<script>");
            script.println("location.href = '/view.jsp?bbsID="+ bbsID +"'");
            script.println("</script>");
        } catch(Exception e) {
            e.printStackTrace();
        }
    %>
</body>

</html>