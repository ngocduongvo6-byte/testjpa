package baividu.io.controllers;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

import baividu.io.entity.User;
import baividu.io.models.IUserService;
import baividu.io.models.UserServiceImpl;
import baividu.io.util.UploadUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet(urlPatterns = {
        "/profile",
        "/profile/update"
})
@MultipartConfig(
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 6 * 1024 * 1024
)
public class ProfileController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final IUserService userService =
            new UserServiceImpl();

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        HttpSession session =
                req.getSession(false);

        if (session == null ||
                session.getAttribute("user") == null) {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/login"
            );

            return;
        }

        User sessionUser =
                (User) session.getAttribute("user");

        User user =
                userService.findById(
                        sessionUser.getUserid()
                );

        if (user == null) {

            session.invalidate();

            resp.sendRedirect(
                    req.getContextPath()
                    + "/login"
            );

            return;
        }

        req.setAttribute("user", user);

        req.getRequestDispatcher(
                "/views/profile.jsp"
        ).forward(req, resp);
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        HttpSession session =
                req.getSession(false);

        if (session == null ||
                session.getAttribute("user") == null) {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/login"
            );

            return;
        }

        User sessionUser =
                (User) session.getAttribute("user");

        User user =
                userService.findById(
                        sessionUser.getUserid()
                );

        if (user == null) {

            session.invalidate();

            resp.sendRedirect(
                    req.getContextPath()
                    + "/login"
            );

            return;
        }

        String fullname =
                req.getParameter("fullname");

        String phone =
                req.getParameter("phone");

        Part imagePart =
                req.getPart("images");

        Map<String, String> errors =
                new HashMap<>();

        // =====================================
        // SERVER VALIDATION - FULLNAME
        // =====================================

        if (fullname == null ||
                fullname.trim().isEmpty()) {

            errors.put(
                    "fullname",
                    "Họ tên không được để trống"
            );

        } else {

            fullname = fullname.trim();

            if (fullname.length() < 2 ||
                    fullname.length() > 100) {

                errors.put(
                        "fullname",
                        "Họ tên phải từ 2 đến 100 ký tự"
                );
            }
        }

        // =====================================
        // SERVER VALIDATION - PHONE
        // =====================================

        if (phone == null ||
                phone.trim().isEmpty()) {

            errors.put(
                    "phone",
                    "Số điện thoại không được để trống"
            );

        } else {

            phone = phone.trim();

            if (!phone.matches(
                    "^(0|\\+84)[0-9]{9,10}$")) {

                errors.put(
                        "phone",
                        "Số điện thoại không hợp lệ"
                );
            }
        }

        // =====================================
        // SERVER VALIDATION - IMAGE
        // =====================================

        if (imagePart != null &&
                imagePart.getSize() > 0) {

            String contentType =
                    imagePart.getContentType();

            if (contentType == null ||
                    !isImageType(contentType)) {

                errors.put(
                        "images",
                        "Chỉ được upload file hình ảnh"
                );
            }

            if (imagePart.getSize()
                    > 5 * 1024 * 1024) {

                errors.put(
                        "images",
                        "Ảnh không được vượt quá 5MB"
                );
            }
        }

        // =====================================
        // CÓ LỖI -> QUAY LẠI JSP
        // =====================================

        if (!errors.isEmpty()) {

            req.setAttribute(
                    "errors",
                    errors
            );

            req.setAttribute(
                    "user",
                    user
            );

            req.getRequestDispatcher(
                    "/views/profile.jsp"
            ).forward(req, resp);

            return;
        }

        // =====================================
        // UPDATE USER
        // =====================================

        user.setFullname(fullname);

        user.setPhone(phone);

        // =====================================
        // UPLOAD IMAGE
        // =====================================

        if (imagePart != null &&
                imagePart.getSize() > 0) {

            String imagePath =
                    UploadUtil.saveFile(
                            imagePart,
                            "profile"
                    );

            if (imagePath != null) {

                user.setImages(imagePath);
            }
        }

        // =====================================
        // SAVE DATABASE
        // =====================================

        try {

            userService.update(user);

        } catch (Exception e) {

            e.printStackTrace();

            req.setAttribute(
                    "error",
                    "Không thể cập nhật thông tin. Vui lòng thử lại."
            );

            req.setAttribute(
                    "user",
                    user
            );

            req.getRequestDispatcher(
                    "/views/profile.jsp"
            ).forward(req, resp);

            return;
        }

        // =====================================
        // UPDATE SESSION
        // =====================================

        session.setAttribute(
                "user",
                user
        );

        session.setAttribute(
                "message",
                "Cập nhật thông tin thành công!"
        );

        // =====================================
        // REDIRECT
        // =====================================

        resp.sendRedirect(
                req.getContextPath()
                + "/profile"
        );
    }

    private boolean isImageType(
            String contentType) {

        return contentType.equalsIgnoreCase(
                "image/jpeg"
        )
        || contentType.equalsIgnoreCase(
                "image/png"
        )
        || contentType.equalsIgnoreCase(
                "image/gif"
        )
        || contentType.equalsIgnoreCase(
                "image/webp"
        );
    }
}