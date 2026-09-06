package baividu.io.controllers;

import java.io.IOException;
import java.sql.Timestamp;

import baividu.io.entity.User;
import baividu.io.models.IUserService;
import baividu.io.models.UserServiceImpl;
import baividu.io.util.EmailUtil;
import baividu.io.util.OtpUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/forgot-password")
public class ForgotPasswordController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private IUserService userService;

    @Override
    public void init() throws ServletException {
        userService = new UserServiceImpl();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
                "/views/forgot-password.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");

        email = email == null ? "" : email.trim();

        // =========================
        // SERVER VALIDATION
        // =========================

        if (email.isEmpty()) {

            request.setAttribute(
                    "error",
                    "Vui lòng nhập email");

            request.getRequestDispatcher(
                    "/views/forgot-password.jsp")
                   .forward(request, response);

            return;
        }

        // =========================
        // TÌM USER
        // =========================

        User user = userService.findByEmail(email);

        if (user == null) {

            request.setAttribute(
                    "error",
                    "Email không tồn tại trong hệ thống");

            request.getRequestDispatcher(
                    "/views/forgot-password.jsp")
                   .forward(request, response);

            return;
        }

        // =========================
        // TẠO OTP
        // =========================

        String otp = OtpUtil.generateOtp();

        long expiryTime =
                System.currentTimeMillis()
                + (5 * 60 * 1000);

        user.setOtp(otp);
        user.setOtpExpiry(
                new Timestamp(expiryTime));

        userService.update(user);

        // =========================
        // GỬI EMAIL
        // =========================

        try {

            EmailUtil.sendOtpEmail(
                    user.getEmail(),
                    otp);

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "error",
                    "Không thể gửi email OTP. Vui lòng kiểm tra cấu hình email.");

            request.getRequestDispatcher(
                    "/views/forgot-password.jsp")
                   .forward(request, response);

            return;
        }

        // =========================
        // LƯU SESSION
        // =========================

        HttpSession session =
                request.getSession();

        session.setAttribute(
                "forgotUserId",
                user.getUserid());

        session.setAttribute(
                "forgotEmail",
                user.getEmail());

        response.sendRedirect(
                request.getContextPath()
                + "/forgot-otp");
    }
}