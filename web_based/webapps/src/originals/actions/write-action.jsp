<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="java.io.*" %>
<%@ page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy" %>
<%@ page import="com.oreilly.servlet.MultipartRequest" %>
<%@ page import="bbs.*" %>
<%@ page import="filetransfer.FileDAO" %>

<%@ include file="/WEB-INF/jspf/getuserid.jspf" %>

<%
    request.setCharacterEncoding("UTF-8");

    // create new Bbs and net bbsId
    BbsDAO bbsDAO = new BbsDAO();
    Bbs bbs= new Bbs();
    bbs.setBbsID(bbsDAO.getNext());
    int bbsID = bbs.getBbsID();
    
    String directory = request.getServletContext().getRealPath("/upload/" + bbsID + "/");
    System.out.println("File save path: "+ directory);
    
    File targetDir = new File(directory);
    if(!targetDir.exists()){
        targetDir.mkdirs();
    }
    
    int maxSize = 1024 * 1024 * 500;
    String encoding = "UTF-8";
    
    MultipartRequest multipartRequest
    = new MultipartRequest(request, directory, maxSize, encoding,
                    new DefaultFileRenamePolicy());
    
    String fileName = multipartRequest.getOriginalFileName("file");
    String fileRealName = multipartRequest.getFilesystemName("file");
    
    String bbsTitle = multipartRequest.getParameter("bbsTitle");
    String bbsContent = multipartRequest.getParameter("bbsContent");
    String isPrivate = multipartRequest.getParameter("isPrivate");
    bbs.setBbsTitle(bbsTitle);
    bbs.setBbsContent(bbsContent);

    if (isPrivate == null) {
        bbs.setIsPrivate(false);
    } else {
        bbs.setIsPrivate(true);
    }
    // finish create bbs
%>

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
            script.println("history.back()");
            script.println("</script>");
        } else {
            if (fileName != null && fileRealName != null) {
            String fileType = fileName.substring(fileName.lastIndexOf('.') + 1);

            // 업로드된 파일, READ ONLY 처리
            //  File uploadedFile = new File(directory, fileName);
            //  Runtime.getRuntime().exec("chmod -R 000 " + uploadedFile);
            //  //uploadedFile.setReadOnly();
            }
        }
        ////////////////////////

        if (bbs.getBbsTitle() == null || bbs.getBbsContent() == null) {
            PrintWriter script = response.getWriter();
            script.println("<script>");
            script.println("alert('입력이 안 된 사항이 있습니다.')");
            script.println("history.back()");
            script.println("</script>");
        } else {
            int result = bbsDAO.write(bbs.getBbsTitle(), userID, bbs.getBbsContent(), bbs.getIsPrivate());
            new FileDAO().upload(fileName, fileRealName, bbs.getBbsID());			
            if (result == -1) {
                PrintWriter script = response.getWriter();
                script.println("<script>");
                script.println("alert('글쓰기에 실패했습니다.')");
                script.println("history.back()");
                script.println("</script>");	
            }
            else {
                PrintWriter script = response.getWriter();
                script.println("<script>");
                script.println("location.href = '/bbs.jsp'");
                script.println("</script>");
            }
        }        
    %>
</body>

</html>