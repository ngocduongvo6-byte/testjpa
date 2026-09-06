package baividu.io.controllers;

import java.io.IOException;
import java.sql.Timestamp;

import baividu.io.entity.User;
import baividu.io.models.IUserService;
import baividu.io.models.UserServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/forgot-otp")
public class ForgotOtpController extends HttpServlet {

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
                "/views/forgot-otp.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null
                || session.getAttribute("forgotUserId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/forgot-password");

            return;
        }

        String otp =
                request.getParameter("otp");

        otp = otp == null ? "" : otp.trim();

        // =========================
        // VALIDATION
        // =========================

        if (!otp.matches("\\d{6}")) {

            request.setAttribute(
                    "error",
                    "OTP phải gồm đúng 6 chữ số");

            request.getRequestDispatcher(
                    "/views/forgot-otp.jsp")
                   .forward(request, response);

            return;
        }

        int userId =
                (Integer) session.getAttribute(
                        "forgotUserId");

        User user =
                userService.findById(userId);

        if (user == null) {

            request.setAttribute(
                    "error",
                    "Không tìm thấy tài khoản");

            request.getRequestDispatcher(
                    "/views/forgot-otp.jsp")
                   .forward(request, response);

            return;
        }

        // =========================
        // KIỂM TRA OTP
        // =========================

        if (user.getOtp() == null
                || !user.getOtp().equals(otp)) {

            request.setAttribute(
                    "error",
                    "OTP không chính xác");

            request.getRequestDispatcher(
                    "/views/forgot-otp.jsp")
                   .forward(request, response);

            return;
        }

        // =========================
        // KIỂM TRA HẾT HẠN
        // =========================

        if (user.getOtpExpiry() == null
                || user.getOtpExpiry()
                       .before(new Timestamp(
                               System.currentTimeMillis()))) {

            request.setAttribute(
                    "error",
                    "OTP đã hết hạn. Vui lòng yêu cầu OTP mới.");

            request.getRequestDispatcher(
                    "/views/forgot-otp.jsp")
                   .forward(request, response);

            return;
        }

        // =========================
        // OTP ĐÚNG
        // =========================

        session.setAttribute(
                "resetUserId",
                user.getUserid());

        // Xóa thông tin OTP cũ
        user.setOtp(null);
        user.setOtpExpiry(null);

        userService.update(user);

        response.sendRedirect(
                request.getContextPath()
                + "/reset-password");
    }
}