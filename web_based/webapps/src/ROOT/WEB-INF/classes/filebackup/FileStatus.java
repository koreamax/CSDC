package filebackup;

import java.io.FileInputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class FileStatus {
    private static final String ROOT_DIRECTORY = "/home/nsr-testserver/share/nsr_content/web_based/webapps/src/ROOT";
    private static final String ORIGINALS_DIRECTORY = "/home/nsr-testserver/share/nsr_content/web_based/webapps/src/originals";
    private static final String BACKUPS_DIRECTORY = "/home/nsr-testserver/share/nsr_content/web_based/webapps/src/backups";

    private String filePath;
    private boolean isBackupAvailable = false;
    private boolean isOriginalAvailable = false;
    private boolean isDifferentFromBackup = false;
    private boolean isDifferentFromOriginal = false;
    private String backupFilePath;
    private String originalFilePath;

    public String getFilePath() {
        return filePath;
    }

    public void setFilePath(String filePath) {
        this.filePath = filePath;
        setBackupAvailable();
        setOriginalAvailable();
    }

    public boolean isBackupAvailable() {
        return isBackupAvailable;
    }

    public boolean isOriginalAvailable() {
        return isOriginalAvailable;
    }

    public boolean isDifferentFromBackup() {
        return isDifferentFromBackup;
    }

    public boolean isDifferentFromOriginal() {
        return isDifferentFromOriginal;
    }

    public String getBackupFilePath() {
        return backupFilePath;
    }

    public String getOriginalFilePath() {
        return originalFilePath;
    }

    private void setBackupAvailable() {
        String relativePath = getRelativePath(filePath);
        String backupPath = BACKUPS_DIRECTORY + relativePath;

        Path backupFilePath = Path.of(backupPath);
        this.isBackupAvailable = Files.exists(backupFilePath);

        setBackupFilePath(backupPath);
        if (this.isBackupAvailable) {
            setDifferentFromBackup();
        }
    }

    private void setOriginalAvailable() {
        String relativePath = getRelativePath(filePath);
        String originalPath = ORIGINALS_DIRECTORY + relativePath;

        Path originalFilePath = Path.of(originalPath);
        this.isOriginalAvailable = Files.exists(originalFilePath);

        setOriginalFilePath(originalPath);
        if (this.isOriginalAvailable) {
            setDifferentFromOriginal();
        }
    }

    private void setDifferentFromBackup() {
        try {
            byte[] hash = getFileHash(filePath);
            byte[] backupHash = getFileHash(backupFilePath);

            this.isDifferentFromBackup = !MessageDigest.isEqual(hash, backupHash);
        } catch (NoSuchAlgorithmException | IOException e) {
            e.printStackTrace();
        }
    }

    private void setDifferentFromOriginal() {
        try {
            byte[] hash = getFileHash(filePath);
            byte[] originalHash = getFileHash(originalFilePath);

            this.isDifferentFromOriginal = !MessageDigest.isEqual(hash, originalHash);
        } catch (NoSuchAlgorithmException | IOException e) {
            e.printStackTrace();
        }
    }

    private void setBackupFilePath(String backupFilePath) {
        this.backupFilePath = backupFilePath;
    }

    private void setOriginalFilePath(String originalFilePath) {
        this.originalFilePath = originalFilePath;
    }

    public String getRelativePath() {
        return filePath.substring(ROOT_DIRECTORY.length());
    }

    public String getRelativePath(String filePath) {
        return filePath.substring(ROOT_DIRECTORY.length());
    }

    private byte[] getFileHash(String filePath) throws NoSuchAlgorithmException, IOException {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        try (FileInputStream fis = new FileInputStream(filePath)) {
            byte[] buffer = new byte[8192];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                md.update(buffer, 0, bytesRead);
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return md.digest();
    }
}