<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%
    String message = null;
    String redirection = null;

    message = (String)session.getAttribute("message");
    session.removeAttribute("message");
%>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <script>
        alert("<%= message %>");
        history.back();
    </script>
</body>

</html>