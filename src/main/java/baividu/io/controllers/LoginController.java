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

@WebServlet("/login")
public class LoginController extends HttpServlet {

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

        request.getRequestDispatcher("/views/login.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        username = username == null ? "" : username.trim();
        password = password == null ? "" : password;

        // =========================
        // SERVER VALIDATION
        // =========================

        if (username.isEmpty()) {
            request.setAttribute(
                    "error",
                    "Vui lòng nhập tên đăng nhập");
            request.getRequestDispatcher("/views/login.jsp")
                   .forward(request, response);
            return;
        }

        if (password.isEmpty()) {
            request.setAttribute(
                    "error",
                    "Vui lòng nhập mật khẩu");
            request.getRequestDispatcher("/views/login.jsp")
                   .forward(request, response);
            return;
        }

        // =========================
        // TÌM USER
        // =========================

        User user = userService.findByUsername(username);

        if (user == null) {
            request.setAttribute(
                    "error",
                    "Tên đăng nhập hoặc mật khẩu không đúng");

            request.getRequestDispatcher("/views/login.jsp")
                   .forward(request, response);
            return;
        }

        // =========================
        // KIỂM TRA PASSWORD
        // =========================

        String passwordHash = PasswordUtil.hashPassword(password);

        if (!passwordHash.equals(user.getPassword())) {

            request.setAttribute(
                    "error",
                    "Tên đăng nhập hoặc mật khẩu không đúng");

            request.getRequestDispatcher("/views/login.jsp")
                   .forward(request, response);
            return;
        }

        // =========================
        // KIỂM TRA ACTIVE
        // =========================

        if (user.getActive() != 1) {

            request.setAttribute(
                    "error",
                    "Tài khoản chưa được kích hoạt. Vui lòng xác nhận OTP qua email.");

            request.getRequestDispatcher("/views/login.jsp")
                   .forward(request, response);
            return;
        }

        // =========================
        // ĐĂNG NHẬP THÀNH CÔNG
        // =========================

        HttpSession session = request.getSession();

        session.setAttribute("user", user);

        response.sendRedirect(
                request.getContextPath() + "/home"
        );
    }
}