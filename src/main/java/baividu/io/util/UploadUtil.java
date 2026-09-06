package baividu.io.util;

import java.io.File;
import java.io.IOException;

import jakarta.servlet.http.Part;

public class UploadUtil {

    private static final String UPLOAD_DIR = "D:\\upload";

    private UploadUtil() {
    }

    public static String saveFile(
            Part part,
            String folder
    ) throws IOException {

        if (part == null || part.getSize() <= 0) {
            return null;
        }

        String originalFileName = getFileName(part);

        if (originalFileName == null || originalFileName.isBlank()) {
            return null;
        }

        String extension = "";

        int dotIndex = originalFileName.lastIndexOf(".");

        if (dotIndex >= 0) {
            extension =
                    originalFileName.substring(dotIndex)
                    .toLowerCase();
        }

        String fileName =
                System.currentTimeMillis()
                + extension;

        File directory =
                new File(UPLOAD_DIR + File.separator + folder);

        if (!directory.exists()) {
            directory.mkdirs();
        }

        File file =
                new File(directory, fileName);

        part.write(file.getAbsolutePath());

        return folder + "/" + fileName;
    }

    private static String getFileName(Part part) {

        String contentDisposition =
                part.getHeader("content-disposition");

        if (contentDisposition == null) {
            return null;
        }

        for (String item :
                contentDisposition.split(";")) {

            item = item.trim();

            if (item.startsWith("filename=")) {

                String fileName =
                        item.substring(
                                item.indexOf('=') + 1
                        )
                        .trim()
                        .replace("\"", "");

                return new File(fileName)
                        .getName();
            }
        }

        return null;
    }

    public static String getUploadDir() {

        return UPLOAD_DIR;
    }
}