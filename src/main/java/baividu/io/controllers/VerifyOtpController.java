package baividu.io.controllers;

import java.io.IOException;
import java.sql.Timestamp;
import java.util.HashMap;
import java.util.Map;

import baividu.io.entity.User;
import baividu.io.models.IUserService;
import baividu.io.models.UserServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/verify-otp")
public class VerifyOtpController extends HttpServlet {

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

        // =====================================
        // KIỂM TRA SESSION
        // =====================================

        if (session == null ||
                session.getAttribute("verifyUserId") == null) {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/register"
            );

            return;
        }

        // =====================================
        // HIỂN THỊ TRANG OTP
        // =====================================

        req.getRequestDispatcher(
                "/views/verify-otp.jsp"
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

        // =====================================
        // KIỂM TRA SESSION
        // =====================================

        if (session == null ||
                session.getAttribute("verifyUserId") == null) {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/register"
            );

            return;
        }

        // =====================================
        // LẤY OTP
        // =====================================

        String otp =
                req.getParameter("otp");

        Map<String, String> errors =
                new HashMap<>();

        // =====================================
        // VALIDATE OTP
        // =====================================

        if (otp == null ||
                otp.trim().isEmpty()) {

            errors.put(
                    "otp",
                    "OTP không được để trống"
            );

        } else {

            otp = otp.trim();

            if (!otp.matches("\\d{6}")) {

                errors.put(
                        "otp",
                        "OTP phải gồm 6 chữ số"
                );
            }
        }

        // =====================================
        // NẾU OTP KHÔNG HỢP LỆ
        // =====================================

        if (!errors.isEmpty()) {

            req.setAttribute(
                    "errors",
                    errors
            );

            req.getRequestDispatcher(
                    "/views/verify-otp.jsp"
            ).forward(req, resp);

            return;
        }

        // =====================================
        // LẤY USER ID TỪ SESSION
        // =====================================

        Object userIdObject =
                session.getAttribute(
                        "verifyUserId"
                );

        int userId;

        try {

            userId =
                    ((Number) userIdObject)
                            .intValue();

        } catch (Exception e) {

            req.setAttribute(
                    "error",
                    "Phiên xác nhận không hợp lệ."
            );

            req.getRequestDispatcher(
                    "/views/verify-otp.jsp"
            ).forward(req, resp);

            return;
        }

        // =====================================
        // TÌM USER
        // =====================================

        User user =
                userService.findById(userId);

        if (user == null) {

            req.setAttribute(
                    "error",
                    "Tài khoản không tồn tại."
            );

            req.getRequestDispatcher(
                    "/views/verify-otp.jsp"
            ).forward(req, resp);

            return;
        }

        // =====================================
        // KIỂM TRA OTP
        // =====================================

        if (user.getOtp() == null ||
                !user.getOtp().equals(otp)) {

            errors.put(
                    "otp",
                    "OTP không chính xác"
            );
        }

        // =====================================
        // KIỂM TRA THỜI GIAN OTP
        // =====================================

        if (user.getOtpExpiry() == null) {

            errors.put(
                    "otp",
                    "OTP không hợp lệ"
            );

        } else {

            Timestamp now =
                    new Timestamp(
                            System.currentTimeMillis()
                    );

            if (now.after(
                    user.getOtpExpiry()
            )) {

                errors.put(
                        "otp",
                        "OTP đã hết hạn"
                );
            }
        }

        // =====================================
        // OTP SAI / HẾT HẠN
        // =====================================

        if (!errors.isEmpty()) {

            req.setAttribute(
                    "errors",
                    errors
            );

            req.getRequestDispatcher(
                    "/views/verify-otp.jsp"
            ).forward(req, resp);

            return;
        }

        // =====================================
        // KÍCH HOẠT TÀI KHOẢN
        // =====================================

        user.setActive(1);

        user.setOtp(null);

        user.setOtpExpiry(null);

        userService.update(user);

        // =====================================
        // XÓA SESSION XÁC THỰC
        // =====================================

        session.removeAttribute(
                "verifyUserId"
        );

        session.removeAttribute(
                "verifyEmail"
        );

        // =====================================
        // THÔNG BÁO
        // =====================================

        session.setAttribute(
                "message",
                "Kích hoạt tài khoản thành công. "
                + "Bạn có thể đăng nhập."
        );

        // =====================================
        // CHUYỂN SANG LOGIN
        // =====================================

        resp.sendRedirect(
                req.getContextPath()
                + "/login"
        );
    }
}