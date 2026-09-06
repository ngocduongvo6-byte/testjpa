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

@WebServlet("/home")
public class HomeController extends HttpServlet {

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

        List<Product> products = productService.findLatest(10);

        request.setAttribute("products", products);

        request.getRequestDispatcher(
                "/views/home.jsp"
        ).forward(request, response);
    }
}