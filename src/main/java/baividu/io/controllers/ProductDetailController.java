package baividu.io.controllers;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import baividu.io.entity.Product;
import baividu.io.models.IProductService;
import baividu.io.models.ProductServiceImpl;

@WebServlet("/product/detail")
public class ProductDetailController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private IProductService productService;

    @Override
    public void init() {
        productService = new ProductServiceImpl();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        if (idParam == null || idParam.trim().isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() + "/product"
            );

            return;
        }

        int id;

        try {

            id = Integer.parseInt(idParam);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath() + "/product"
            );

            return;
        }

        if (id <= 0) {

            response.sendRedirect(
                    request.getContextPath() + "/product"
            );

            return;
        }

        Product product =
                productService.findById(id);

        if (product == null) {

            response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Không tìm thấy sản phẩm"
            );

            return;
        }

        request.setAttribute("product", product);

        request.getRequestDispatcher(
                "/views/product/product-detail.jsp"
        ).forward(request, response);
    }
}