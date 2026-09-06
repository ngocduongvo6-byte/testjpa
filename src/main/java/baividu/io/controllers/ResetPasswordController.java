package baividu.io.controllers;

import java.io.IOException;

import baividu.io.entity.User;
import baividu.io.models.IUserService;
import baividu.io.models.UserServiceImpl;
import baividu.io.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/reset-password")
public class ResetPasswordController extends HttpServlet {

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

        HttpSession session =
                request.getSession(false);

        if (session == null
                || session.getAttribute("resetUserId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/forgot-password");

            return;
        }

        request.getRequestDispatcher(
                "/views/reset-password.jsp")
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
                || session.getAttribute("resetUserId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/forgot-password");

            return;
        }

        String password =
                request.getParameter("password");

        String confirmPassword =
                request.getParameter("confirmPassword");

        password =
                password == null ? "" : password;

        confirmPassword =
                confirmPassword == null
                        ? ""
                        : confirmPassword;

        // =========================
        // SERVER VALIDATION
        // =========================

        if (password.isEmpty()) {

            request.setAttribute(
                    "error",
                    "Vui lòng nhập mật khẩu mới");

            request.getRequestDispatcher(
                    "/views/reset-password.jsp")
                   .forward(request, response);

            return;
        }

        if (password.length() < 6) {

            request.setAttribute(
                    "error",
                    "Mật khẩu phải có ít nhất 6 ký tự");

            request.getRequestDispatcher(
                    "/views/reset-password.jsp")
                   .forward(request, response);

            return;
        }

        if (!password.equals(confirmPassword)) {

            request.setAttribute(
                    "error",
                    "Mật khẩu xác nhận không khớp");

            request.getRequestDispatcher(
                    "/views/reset-password.jsp")
                   .forward(request, response);

            return;
        }

        // =========================
        // TÌM USER
        // =========================

        int userId =
                (Integer) session.getAttribute(
                        "resetUserId");

        User user =
                userService.findById(userId);

        if (user == null) {

            request.setAttribute(
                    "error",
                    "Không tìm thấy tài khoản");

            request.getRequestDispatcher(
                    "/views/reset-password.jsp")
                   .forward(request, response);

            return;
        }

        // =========================
        // ĐỔI PASSWORD
        // =========================

        user.setPassword(
                PasswordUtil.hashPassword(password));

        userService.update(user);

        // =========================
        // XÓA SESSION RESET
        // =========================

        session.removeAttribute("resetUserId");
        session.removeAttribute("forgotUserId");
        session.removeAttribute("forgotEmail");

        request.setAttribute(
                "success",
                "Đổi mật khẩu thành công. Vui lòng đăng nhập.");

        request.getRequestDispatcher(
                "/views/login.jsp")
               .forward(request, response);
    }
}