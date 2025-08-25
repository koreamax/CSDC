package filebackup;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/filebackup")
public class BackupAndRestoreServlet extends HttpServlet {
    private static final String ROOT_DIRECTORY = "/home/nsr-testserver/share/nsr_content/web_based/webapps/src/ROOT";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String method = request.getParameter("method");
        String filePath = request.getParameter("file");

        if (method == null || method.isEmpty() || filePath == null || filePath.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/backup-restore.jsp");
        }

        BackupAndRestoreManager backupManager = new BackupAndRestoreManager();
        FileStatus fileStatus = new FileStatus();
        fileStatus.setFilePath(ROOT_DIRECTORY + filePath);

        if (method.equals("backup")) {
            backupManager.backup(fileStatus);
        } else if (method.equals("restoreFromBackup")) {
            backupManager.restoreFromBackup(fileStatus);
        } else if (method.equals("restoreFromOriginal")) {
            backupManager.restoreFromOriginal(fileStatus);
        }

        response.sendRedirect(request.getContextPath() + "/admin/backup-restore.jsp");
    }
}
