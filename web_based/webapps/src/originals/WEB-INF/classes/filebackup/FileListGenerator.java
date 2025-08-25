package filebackup;

import java.io.File;
import java.util.ArrayList;
import java.util.List;

public class FileListGenerator {
    private static final String ROOT_DIRECTORY = "/home/nsr-testserver/share/nsr_content/web_based/webapps/src/ROOT";

    public List<FileStatus> getJspAndJavaFiles() {
        List<FileStatus> fileStatusList = new ArrayList<>();
        File directory = new File(ROOT_DIRECTORY);

        if (directory.exists() && directory.isDirectory()) {
            exploreDirectory(directory, fileStatusList);
        }

        return fileStatusList;
    }

    private void exploreDirectory(File directory, List<FileStatus> fileStatusList) {
        File[] files = directory.listFiles();
        if (files == null) {
            return;
        }

        for (File file : files) {
            if (file.isDirectory()) {
                exploreDirectory(file, fileStatusList);
            } else if (file.isFile() && (file.getName().endsWith(".jsp") || file.getName().endsWith(".java"))) {
                FileStatus fileStatus = new FileStatus();
                fileStatus.setFilePath(file.getAbsolutePath());
                fileStatusList.add(fileStatus);
            }
        }
    }
}