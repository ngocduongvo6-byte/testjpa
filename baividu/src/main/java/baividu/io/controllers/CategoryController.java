package baividu.io.controllers;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import baividu.io.entity.Category;
import baividu.io.models.CategoryServiceImpl;
import baividu.io.models.ICategoryService;

@WebServlet(urlPatterns = {
        "/admin/categories",
        "/admin/category/add",
        "/admin/category/insert",
        "/admin/category/edit",
        "/admin/category/update",
        "/admin/category/delete"
})
public class CategoryController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ICategoryService cateService =
            new CategoryServiceImpl();

    // =====================================================
    // GET
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String url = req.getRequestURI();

        // =========================
        // DANH SÁCH CATEGORY
        // =========================
        if (url.contains("/admin/categories")) {

            req.setAttribute(
                    "listcate",
                    cateService.findAll()
            );

            req.getRequestDispatcher(
                    "/views/admin/category-list.jsp"
            ).forward(req, resp);

            return;
        }

        // =========================
        // TRANG THÊM CATEGORY
        // =========================
        if (url.contains("/admin/category/add")) {

            req.getRequestDispatcher(
                    "/views/admin/category-add.jsp"
            ).forward(req, resp);

            return;
        }

        // =========================
        // TRANG SỬA CATEGORY
        // =========================
        if (url.contains("/admin/category/edit")) {

            String idParam =
                    req.getParameter("id");

            if (idParam == null
                    || idParam.trim().isEmpty()) {

                resp.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Thiếu Category ID"
                );

                return;
            }

            int id;

            try {

                id = Integer.parseInt(idParam);

            } catch (NumberFormatException e) {

                resp.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Category ID không hợp lệ"
                );

                return;
            }

            Category category =
                    cateService.findById(id);

            if (category == null) {

                resp.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Không tìm thấy Category"
                );

                return;
            }

            req.setAttribute(
                    "cate",
                    category
            );

            req.getRequestDispatcher(
                    "/views/admin/category-edit.jsp"
            ).forward(req, resp);

            return;
        }

        // =========================
        // XÓA CATEGORY
        // =========================
        if (url.contains("/admin/category/delete")) {

            String idParam =
                    req.getParameter("id");

            if (idParam == null
                    || idParam.trim().isEmpty()) {

                resp.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Thiếu Category ID"
                );

                return;
            }

            int id;

            try {

                id = Integer.parseInt(idParam);

            } catch (NumberFormatException e) {

                resp.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Category ID không hợp lệ"
                );

                return;
            }

            cateService.delete(id);

            resp.sendRedirect(
                    req.getContextPath()
                    + "/admin/categories"
            );

            return;
        }
    }

    // =====================================================
    // POST
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String url = req.getRequestURI();

        // =================================================
        // INSERT CATEGORY
        // =================================================

        if (url.contains("/admin/category/insert")) {

            String categoryname =
                    req.getParameter("categoryname");

            String images =
                    req.getParameter("images");

            String statusParam =
                    req.getParameter("status");


            // -------------------------
            // Kiểm tra tên Category
            // -------------------------

            if (categoryname == null
                    || categoryname.trim().isEmpty()) {

                req.setAttribute(
                        "error",
                        "Category name không được để trống!"
                );

                req.getRequestDispatcher(
                        "/views/admin/category-add.jsp"
                ).forward(req, resp);

                return;
            }


            // -------------------------
            // Xử lý Status
            // -------------------------

            int status = 1;

            /*
             * Nếu JSP gửi status = 1 hoặc 0
             * thì lấy giá trị đó.
             *
             * Nếu status bị null
             * thì mặc định = 1.
             */

            if (statusParam != null
                    && !statusParam.trim().isEmpty()) {

                try {

                    status =
                            Integer.parseInt(
                                    statusParam
                            );

                } catch (NumberFormatException e) {

                    status = 1;
                }
            }


            // -------------------------
            // Tạo Category
            // -------------------------

            Category category =
                    new Category();

            category.setCategoryname(
                    categoryname.trim()
            );

            category.setImages(
                    images
            );

            category.setStatus(
                    status
            );


            // -------------------------
            // Lưu Database
            // -------------------------

            try {

                cateService.insert(category);

                resp.sendRedirect(
                        req.getContextPath()
                        + "/admin/categories"
                );

            } catch (Exception e) {

                e.printStackTrace();

                req.setAttribute(
                        "error",
                        e.getMessage()
                );

                req.getRequestDispatcher(
                        "/views/admin/category-add.jsp"
                ).forward(req, resp);
            }

            return;
        }


        // =================================================
        // UPDATE CATEGORY
        // =================================================

        if (url.contains("/admin/category/update")) {

            String idParam =
                    req.getParameter("categoryid");

            String categoryname =
                    req.getParameter("categoryname");

            String images =
                    req.getParameter("images");

            String statusParam =
                    req.getParameter("status");


            // -------------------------
            // Kiểm tra ID
            // -------------------------

            if (idParam == null
                    || idParam.trim().isEmpty()) {

                resp.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Category ID không được để trống"
                );

                return;
            }


            int categoryid;

            try {

                categoryid =
                        Integer.parseInt(idParam);

            } catch (NumberFormatException e) {

                resp.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Category ID không hợp lệ"
                );

                return;
            }


            // -------------------------
            // Status
            // -------------------------

            int status = 1;

            if (statusParam != null
                    && !statusParam.trim().isEmpty()) {

                try {

                    status =
                            Integer.parseInt(
                                    statusParam
                            );

                } catch (NumberFormatException e) {

                    status = 1;
                }
            }


            // -------------------------
            // Tìm Category
            // -------------------------

            Category category =
                    cateService.findById(
                            categoryid
                    );

            if (category == null) {

                resp.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Không tìm thấy Category"
                );

                return;
            }


            // -------------------------
            // Cập nhật
            // -------------------------

            category.setCategoryname(
                    categoryname
            );

            category.setImages(
                    images
            );

            category.setStatus(
                    status
            );


            cateService.update(category);


            resp.sendRedirect(
                    req.getContextPath()
                    + "/admin/categories"
            );

            return;
        }
    }
}