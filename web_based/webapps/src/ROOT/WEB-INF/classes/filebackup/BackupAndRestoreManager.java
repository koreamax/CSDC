package filebackup;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;

public class BackupAndRestoreManager {
    public void backup(FileStatus fileStatus) {
        try {
            Path source = Path.of(fileStatus.getFilePath());
            Path destination = Path.of(fileStatus.getBackupFilePath());

            Files.createDirectories(destination.getParent());
            if (!Files.exists(destination)) {
                Files.createFile(destination);
            }
            Files.copy(source, destination, StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void restoreFromBackup(FileStatus fileStatus) {
        try {
            Path source = Path.of(fileStatus.getBackupFilePath());
            Path destination = Path.of(fileStatus.getFilePath());

            Files.createDirectories(destination.getParent());
            if (!Files.exists(destination)) {
                Files.createFile(destination);
            }
            Files.copy(source, destination, StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void restoreFromOriginal(FileStatus fileStatus) {
        try {
            Path source = Path.of(fileStatus.getOriginalFilePath());
            Path destination = Path.of(fileStatus.getFilePath());

            Files.createDirectories(destination.getParent());
            if (!Files.exists(destination)) {
                Files.createFile(destination);
            }
            Files.copy(source, destination, StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
