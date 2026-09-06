package baividu.io.controllers;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import baividu.io.entity.Product;
import baividu.io.models.IProductService;
import baividu.io.models.ProductServiceImpl;

@WebServlet("/product")
public class ProductListController extends HttpServlet {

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

        int page = 1;

        String pageParam = request.getParameter("page");

        try {

            if (pageParam != null) {
                page = Integer.parseInt(pageParam);
            }

        } catch (NumberFormatException e) {
            page = 1;
        }

        if (page < 1) {
            page = 1;
        }

        int pageSize = 6;

        long totalProducts = productService.count();

        int totalPages =
                (int) Math.ceil(
                        (double) totalProducts / pageSize
                );

        if (totalPages > 0 && page > totalPages) {
            page = totalPages;
        }

        List<Product> products =
                productService.findPage(page, pageSize);

        request.setAttribute("products", products);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);

        request.getRequestDispatcher(
                "/views/product/product-list.jsp"
        ).forward(request, response);
    }
}