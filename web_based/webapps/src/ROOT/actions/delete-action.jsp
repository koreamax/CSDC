<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.PrintWriter" %>
<%@ page import="bbs.*" %>

<%
    request.setCharacterEncoding("UTF-8");

    int bbsID = 0;
    Bbs bbs = null;
%>

<%@ include file="/WEB-INF/jspf/getuserid.jspf" %>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <% 
        if (userID == null) {
            PrintWriter script = response.getWriter();
            script.println("<script>");
            script.println("alert('로그인을 하세요.')");
            script.println("location.href = '/login.jsp'");
            script.println("</script>");
        }

        if (request.getParameter("bbsID") != null) {
            bbsID = Integer.parseInt(request.getParameter("bbsID"));
        }

        if (bbsID == 0) {
            PrintWriter script = response.getWriter();
            script.println("<script>");
            script.println("alert('유효하지 않는 글입니다.')");
            script.println("location.href = '/bbs.jsp'");
            script.println("</script>");
        }

        bbs = new BbsDAO().getBbs(bbsID);
        if (!userID.equals(bbs.getUserID())) {
            PrintWriter script = response.getWriter();
            script.println("<script>");
            script.println("alert('권한이 없습니다.')");
            script.println("location.href = 'bbs.jsp'");
            script.println("</script>");
        } else {
            BbsDAO bbsDAO = new BbsDAO();
            int result = bbsDAO.delete(bbsID);
            if (result == -1) {
                PrintWriter script = response.getWriter();
                script.println("<script>");
                script.println("alert('글 삭제에 실패 했습니다.')");
                script.println("location.href = '/bbs.jsp'");
                script.println("</script>");
            } else {
                PrintWriter script = response.getWriter();
                script.println("<script>");
                script.println("location.href = '/bbs.jsp'");
                script.println("</script>");
            }				
        }		
    %>
</body>

</html>