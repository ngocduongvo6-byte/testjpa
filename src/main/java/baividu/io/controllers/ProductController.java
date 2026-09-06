package baividu.io.controllers;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import baividu.io.entity.Category;
import baividu.io.entity.Product;
import baividu.io.models.CategoryServiceImpl;
import baividu.io.models.ICategoryService;
import baividu.io.models.IProductService;
import baividu.io.models.ProductServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet({
    "/admin/products",
    "/admin/product/add",
    "/admin/product/insert",
    "/admin/product/edit",
    "/admin/product/update",
    "/admin/product/delete"
})

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 10 * 1024 * 1024
)

public class ProductController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private IProductService productService;

    private ICategoryService categoryService;

    private static final String UPLOAD_DIR =
            "D:/upload/product";

    @Override
    public void init()
            throws ServletException {

        productService =
                new ProductServiceImpl();

        categoryService =
                new CategoryServiceImpl();
    }

    // ==================================================
    // GET
    // ==================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String path =
                request.getServletPath();

        // =========================
        // LIST
        // =========================

        if (path.equals("/admin/products")) {

            List<Product> products =
                    productService.findAll();

            request.setAttribute(
                    "products",
                    products
            );

            request.getRequestDispatcher(
                    "/views/admin/product-list.jsp")
                   .forward(
                        request,
                        response
                   );

            return;
        }

        // =========================
        // ADD
        // =========================

        if (path.equals("/admin/product/add")) {

            List<Category> categories =
                    categoryService.findAll();

            request.setAttribute(
                    "categories",
                    categories
            );

            request.getRequestDispatcher(
                    "/views/admin/product-add.jsp")
                   .forward(
                        request,
                        response
                   );

            return;
        }

        // =========================
        // EDIT
        // =========================

        if (path.equals("/admin/product/edit")) {

            String id =
                    request.getParameter("id");

            int productId;

            try {

                productId =
                        Integer.parseInt(id);

            } catch (Exception e) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/products"
                );

                return;
            }

            Product product =
                    productService.findById(
                            productId
                    );

            if (product == null) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/products"
                );

                return;
            }

            List<Category> categories =
                    categoryService.findAll();

            request.setAttribute(
                    "product",
                    product
            );

            request.setAttribute(
                    "categories",
                    categories
            );

            request.getRequestDispatcher(
                    "/views/admin/product-edit.jsp")
                   .forward(
                        request,
                        response
                   );

            return;
        }

        // =========================
        // DELETE
        // =========================

        if (path.equals("/admin/product/delete")) {

            String id =
                    request.getParameter("id");

            try {

                int productId =
                        Integer.parseInt(id);

                if (productId > 0) {

                    productService.delete(
                            productId
                    );
                }

            } catch (Exception e) {

                e.printStackTrace();
            }

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/products"
            );
        }
    }

    // ==================================================
    // POST
    // ==================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String path =
                request.getServletPath();

        // =========================
        // INSERT
        // =========================

        if (path.equals("/admin/product/insert")) {

            insertProduct(
                    request,
                    response
            );

            return;
        }

        // =========================
        // UPDATE
        // =========================

        if (path.equals("/admin/product/update")) {

            updateProduct(
                    request,
                    response
            );
        }
    }

    // ==================================================
    // INSERT PRODUCT
    // ==================================================

    private void insertProduct(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Map<String, String> errors =
                new HashMap<>();

        String productName =
                request.getParameter(
                        "productname"
                );

        String description =
                request.getParameter(
                        "description"
                );

        String priceParam =
                request.getParameter(
                        "price"
                );

        String quantityParam =
                request.getParameter(
                        "quantity"
                );

        String categoryIdParam =
                request.getParameter(
                        "categoryid"
                );

        String statusParam =
                request.getParameter(
                        "status"
                );

        // =========================
        // NAME
        // =========================

        productName =
                productName == null
                        ? ""
                        : productName.trim();

        if (productName.isEmpty()) {

            errors.put(
                    "productname",
                    "Tên sản phẩm không được để trống"
            );

        } else if (
                productName.length() < 2
                || productName.length() > 150) {

            errors.put(
                    "productname",
                    "Tên sản phẩm phải từ 2 đến 150 ký tự"
            );
        }

        // =========================
        // PRICE
        // =========================

        double price = 0;

        try {

            price =
                    Double.parseDouble(
                            priceParam
                    );

            if (price <= 0) {

                errors.put(
                        "price",
                        "Giá sản phẩm phải lớn hơn 0"
                );
            }

        } catch (Exception e) {

            errors.put(
                    "price",
                    "Giá sản phẩm không hợp lệ"
            );
        }

        // =========================
        // QUANTITY
        // =========================

        int quantity = 0;

        try {

            quantity =
                    Integer.parseInt(
                            quantityParam
                    );

            if (quantity < 0) {

                errors.put(
                        "quantity",
                        "Số lượng không được nhỏ hơn 0"
                );
            }

        } catch (Exception e) {

            errors.put(
                    "quantity",
                    "Số lượng không hợp lệ"
            );
        }

        // =========================
        // CATEGORY
        // =========================

        int categoryId = 0;

        try {

            categoryId =
                    Integer.parseInt(
                            categoryIdParam
                    );

            if (categoryId <= 0) {

                errors.put(
                        "categoryid",
                        "Vui lòng chọn danh mục"
                );
            }

        } catch (Exception e) {

            errors.put(
                    "categoryid",
                    "Danh mục không hợp lệ"
            );
        }

        Category category = null;

        if (!errors.containsKey("categoryid")) {

            category =
                    categoryService.findById(
                            categoryId
                    );

            if (category == null) {

                errors.put(
                        "categoryid",
                        "Danh mục không tồn tại"
                );
            }
        }

        // =========================
        // STATUS
        // =========================

        int status = 1;

        if (
            statusParam == null
            || (
                !statusParam.equals("0")
                && !statusParam.equals("1")
            )
        ) {

            errors.put(
                    "status",
                    "Trạng thái không hợp lệ"
            );

        } else {

            status =
                    Integer.parseInt(
                            statusParam
                    );
        }

        // =========================
        // IMAGE
        // =========================

        Part imagePart =
                request.getPart("images");

        if (imagePart != null
                && imagePart.getSize() > 0) {

            validateImage(
                    imagePart,
                    errors
            );
        }

        // =========================
        // ERROR
        // =========================

        if (!errors.isEmpty()) {

            request.setAttribute(
                    "errors",
                    errors
            );

            request.setAttribute(
                    "categories",
                    categoryService.findAll()
            );

            request.getRequestDispatcher(
                    "/views/admin/product-add.jsp")
                   .forward(
                        request,
                        response
                   );

            return;
        }

        // =========================
        // UPLOAD IMAGE
        // =========================

        String imageName = null;

        if (imagePart != null
                && imagePart.getSize() > 0) {

            imageName =
                    saveImage(imagePart);
        }

        // =========================
        // CREATE PRODUCT
        // =========================

        Product product =
                Product.builder()
                    .productname(productName)
                    .description(description)
                    .price(price)
                    .quantity(quantity)
                    .images(imageName)
                    .status(status)
                    .category(category)
                    .build();

        productService.insert(product);

        response.sendRedirect(
                request.getContextPath()
                + "/admin/products"
        );
    }

    // ==================================================
    // UPDATE PRODUCT
    // ==================================================

    private void updateProduct(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Map<String, String> errors =
                new HashMap<>();

        String idParam =
                request.getParameter(
                        "productid"
                );

        String productName =
                request.getParameter(
                        "productname"
                );

        String description =
                request.getParameter(
                        "description"
                );

        String priceParam =
                request.getParameter(
                        "price"
                );

        String quantityParam =
                request.getParameter(
                        "quantity"
                );

        String categoryIdParam =
                request.getParameter(
                        "categoryid"
                );

        String statusParam =
                request.getParameter(
                        "status"
                );

        // =========================
        // PRODUCT ID
        // =========================

        int productId = 0;

        try {

            productId =
                    Integer.parseInt(
                            idParam
                    );

            if (productId <= 0) {

                errors.put(
                        "productid",
                        "ID sản phẩm không hợp lệ"
                );
            }

        } catch (Exception e) {

            errors.put(
                    "productid",
                    "ID sản phẩm không hợp lệ"
            );
        }

        Product product = null;

        if (!errors.containsKey("productid")) {

            product =
                    productService.findById(
                            productId
                    );

            if (product == null) {

                errors.put(
                        "productid",
                        "Không tìm thấy sản phẩm"
                );
            }
        }

        // =========================
        // NAME
        // =========================

        productName =
                productName == null
                        ? ""
                        : productName.trim();

        if (productName.isEmpty()) {

            errors.put(
                    "productname",
                    "Tên sản phẩm không được để trống"
            );

        } else if (
                productName.length() < 2
                || productName.length() > 150) {

            errors.put(
                    "productname",
                    "Tên sản phẩm phải từ 2 đến 150 ký tự"
            );
        }

        // =========================
        // PRICE
        // =========================

        double price = 0;

        try {

            price =
                    Double.parseDouble(
                            priceParam
                    );

            if (price <= 0) {

                errors.put(
                        "price",
                        "Giá sản phẩm phải lớn hơn 0"
                );
            }

        } catch (Exception e) {

            errors.put(
                    "price",
                    "Giá sản phẩm không hợp lệ"
            );
        }

        // =========================
        // QUANTITY
        // =========================

        int quantity = 0;

        try {

            quantity =
                    Integer.parseInt(
                            quantityParam
                    );

            if (quantity < 0) {

                errors.put(
                        "quantity",
                        "Số lượng không được nhỏ hơn 0"
                );
            }

        } catch (Exception e) {

            errors.put(
                    "quantity",
                    "Số lượng không hợp lệ"
            );
        }

        // =========================
        // CATEGORY
        // =========================

        int categoryId = 0;

        try {

            categoryId =
                    Integer.parseInt(
                            categoryIdParam
                    );

            if (categoryId <= 0) {

                errors.put(
                        "categoryid",
                        "Vui lòng chọn danh mục"
                );
            }

        } catch (Exception e) {

            errors.put(
                    "categoryid",
                    "Danh mục không hợp lệ"
            );
        }

        Category category = null;

        if (!errors.containsKey("categoryid")) {

            category =
                    categoryService.findById(
                            categoryId
                    );

            if (category == null) {

                errors.put(
                        "categoryid",
                        "Danh mục không tồn tại"
                );
            }
        }

        // =========================
        // STATUS
        // =========================

        int status = 1;

        if (
            statusParam == null
            || (
                !statusParam.equals("0")
                && !statusParam.equals("1")
            )
        ) {

            errors.put(
                    "status",
                    "Trạng thái không hợp lệ"
            );

        } else {

            status =
                    Integer.parseInt(
                            statusParam
                    );
        }

        // =========================
        // IMAGE
        // =========================

        Part imagePart =
                request.getPart("images");

        if (imagePart != null
                && imagePart.getSize() > 0) {

            validateImage(
                    imagePart,
                    errors
            );
        }

        // =========================
        // ERROR
        // =========================

        if (!errors.isEmpty()) {

            request.setAttribute(
                    "errors",
                    errors
            );

            request.setAttribute(
                    "product",
                    product
            );

            request.setAttribute(
                    "categories",
                    categoryService.findAll()
            );

            request.getRequestDispatcher(
                    "/views/admin/product-edit.jsp")
                   .forward(
                        request,
                        response
                   );

            return;
        }

        // =========================
        // IMAGE
        // =========================

        String imageName =
                product.getImages();

        if (imagePart != null
                && imagePart.getSize() > 0) {

            imageName =
                    saveImage(imagePart);
        }

        // =========================
        // UPDATE
        // =========================

        product.setProductname(
                productName
        );

        product.setDescription(
                description
        );

        product.setPrice(
                price
        );

        product.setQuantity(
                quantity
        );

        product.setImages(
                imageName
        );

        product.setStatus(
                status
        );

        product.setCategory(
                category
        );

        productService.update(product);

        response.sendRedirect(
                request.getContextPath()
                + "/admin/products"
        );
    }

    // ==================================================
    // VALIDATE IMAGE
    // ==================================================

    private void validateImage(
            Part part,
            Map<String, String> errors) {

        long maxSize =
                5 * 1024 * 1024;

        if (part.getSize() > maxSize) {

            errors.put(
                    "images",
                    "Ảnh không được lớn hơn 5MB"
            );

            return;
        }

        String contentType =
                part.getContentType();

        if (
            contentType == null
            || (
                !contentType.equals(
                    "image/jpeg"
                )
                && !contentType.equals(
                    "image/png"
                )
                && !contentType.equals(
                    "image/gif"
                )
                && !contentType.equals(
                    "image/webp"
                )
            )
        ) {

            errors.put(
                    "images",
                    "Chỉ chấp nhận JPG, PNG, GIF hoặc WEBP"
            );
        }
    }

    // ==================================================
    // SAVE IMAGE
    // ==================================================

    private String saveImage(
            Part part)
            throws IOException {

        File uploadDir =
                new File(UPLOAD_DIR);

        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String submittedFileName =
                part.getSubmittedFileName();

        String extension = "";

        if (
            submittedFileName != null
            && submittedFileName.contains(".")
        ) {

            extension =
                    submittedFileName.substring(
                        submittedFileName.lastIndexOf(".")
                    );
        }

        String fileName =
                System.currentTimeMillis()
                + extension;

        Path filePath =
                Path.of(
                    UPLOAD_DIR,
                    fileName
                );

        Files.copy(
                part.getInputStream(),
                filePath,
                StandardCopyOption.REPLACE_EXISTING
        );

        return fileName;
    }
}