package baividu.io.controllers;

import java.io.IOException;
import java.sql.Timestamp;
import java.util.HashMap;
import java.util.Map;

import baividu.io.entity.User;
import baividu.io.models.IUserService;
import baividu.io.models.UserServiceImpl;
import baividu.io.util.EmailUtil;
import baividu.io.util.OtpUtil;
import baividu.io.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterController extends HttpServlet {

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

        req.getRequestDispatcher(
                "/views/register.jsp"
        ).forward(req, resp);
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String username =
                req.getParameter("username");

        String email =
                req.getParameter("email");

        String password =
                req.getParameter("password");

        String confirmPassword =
                req.getParameter("confirmPassword");

        Map<String, String> errors =
                new HashMap<>();

        // =====================================
        // USERNAME
        // =====================================

        if (username == null ||
                username.trim().isEmpty()) {

            errors.put(
                    "username",
                    "Tên tài khoản không được để trống"
            );

        } else {

            username = username.trim();

            if (!username.matches(
                    "^[a-zA-Z0-9_]{4,50}$")) {

                errors.put(
                        "username",
                        "Username phải từ 4-50 ký tự, "
                        + "chỉ gồm chữ, số và dấu gạch dưới"
                );
            }
        }

        // =====================================
        // EMAIL
        // =====================================

        if (email == null ||
                email.trim().isEmpty()) {

            errors.put(
                    "email",
                    "Email không được để trống"
            );

        } else {

            email = email.trim();

            if (!email.matches(
                    "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {

                errors.put(
                        "email",
                        "Email không hợp lệ"
                );
            }
        }

        // =====================================
        // PASSWORD
        // =====================================

        if (password == null ||
                password.isEmpty()) {

            errors.put(
                    "password",
                    "Mật khẩu không được để trống"
            );

        } else if (
                password.length() < 6 ||
                password.length() > 100) {

            errors.put(
                    "password",
                    "Mật khẩu phải từ 6-100 ký tự"
            );
        }

        // =====================================
        // CONFIRM PASSWORD
        // =====================================

        if (confirmPassword == null ||
                confirmPassword.isEmpty()) {

            errors.put(
                    "confirmPassword",
                    "Vui lòng nhập lại mật khẩu"
            );

        } else if (
                password != null &&
                !password.equals(confirmPassword)) {

            errors.put(
                    "confirmPassword",
                    "Mật khẩu nhập lại không khớp"
            );
        }

        // =====================================
        // KIỂM TRA USERNAME TRÙNG
        // =====================================

        if (!errors.containsKey("username")) {

            User oldUser =
                    userService.findByUsername(
                            username
                    );

            if (oldUser != null) {

                errors.put(
                        "username",
                        "Username đã tồn tại"
                );
            }
        }

        // =====================================
        // KIỂM TRA EMAIL TRÙNG
        // =====================================

        if (!errors.containsKey("email")) {

            User oldUser =
                    userService.findByEmail(
                            email
                    );

            if (oldUser != null) {

                errors.put(
                        "email",
                        "Email đã được sử dụng"
                );
            }
        }

        // =====================================
        // CÓ LỖI
        // =====================================

        if (!errors.isEmpty()) {

            req.setAttribute(
                    "errors",
                    errors
            );

            req.setAttribute(
                    "username",
                    username
            );

            req.setAttribute(
                    "email",
                    email
            );

            req.getRequestDispatcher(
                    "/views/register.jsp"
            ).forward(req, resp);

            return;
        }

        // =====================================
        // TẠO OTP
        // =====================================

        String otp =
                OtpUtil.generateOtp();

        long fiveMinutes =
                5 * 60 * 1000L;

        Timestamp otpExpiry =
                new Timestamp(
                        System.currentTimeMillis()
                        + fiveMinutes
                );

        // =====================================
        // TẠO USER
        // =====================================

        User user =
                User.builder()
                    .username(username)
                    .email(email)
                    .password(
                            PasswordUtil.hashPassword(
                                    password
                            )
                    )
                    .fullname("")
                    .phone("")
                    .images(null)
                    .active(0)
                    .otp(otp)
                    .otpExpiry(otpExpiry)
                    .build();

        try {

            // =================================
            // INSERT DATABASE
            // =================================

            userService.insert(user);

            // =================================
            // GỬI OTP
            // =================================

            EmailUtil.sendOtpEmail(
                    email,
                    otp
            );

            // =================================
            // LƯU USER ID VÀO SESSION
            // =================================

            req.getSession().setAttribute(
                    "verifyUserId",
                    user.getUserid()
            );

            req.getSession().setAttribute(
                    "verifyEmail",
                    email
            );
            System.out.println("========== REGISTER DEBUG ==========");
            System.out.println("User ID: " + user.getUserid());
            System.out.println("Session ID: " + req.getSession().getId());
            System.out.println("verifyUserId: " +
                    req.getSession().getAttribute("verifyUserId"));
            System.out.println("====================================");

            // =================================
            // CHUYỂN SANG XÁC NHẬN OTP
            // =================================

            resp.sendRedirect(
                    req.getContextPath()
                    + "/verify-otp"
            );

        } catch (Exception e) {

            e.printStackTrace();

            req.setAttribute(
                    "error",
                    "Đăng ký thất bại. "
                    + "Vui lòng thử lại."
            );

            req.getRequestDispatcher(
                    "/views/register.jsp"
            ).forward(req, resp);
        }
    }
}