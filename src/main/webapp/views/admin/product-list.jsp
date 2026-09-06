<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>

    <title>Quản lý sản phẩm</title>

    <style>

        .product-list-page {
            padding: 25px 0;
        }

        .product-list-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .product-list-title {
            margin: 0;
            font-weight: 600;
        }

        .product-table-card {
            background: #fff;
            border: 1px solid #dee2e6;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 3px 12px rgba(0,0,0,.06);
        }

        .product-image {
            width: 65px;
            height: 65px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #dee2e6;
        }

        .product-actions {
            white-space: nowrap;
        }

        .product-empty {
            text-align: center;
            padding: 40px;
            color: #6c757d;
        }

        @media(max-width:768px) {

            .product-list-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 12px;
            }

            .product-table-card {
                overflow-x: auto;
            }

        }

    </style>

</head>

<body>

<div class="container product-list-page">

    <div class="product-list-header">

        <h2 class="product-list-title">
            Quản lý sản phẩm
        </h2>

        <a
            href="${pageContext.request.contextPath}/admin/product/add"
            class="btn btn-primary">

            + Thêm sản phẩm

        </a>

    </div>


    <div class="product-table-card">

        <table class="table table-hover align-middle mb-0">

            <thead class="table-light">

                <tr>

                    <th>ID</th>

                    <th>Ảnh</th>

                    <th>Tên sản phẩm</th>

                    <th>Danh mục</th>

                    <th>Giá</th>

                    <th>Số lượng</th>

                    <th>Trạng thái</th>

                    <th>Thao tác</th>

                </tr>

            </thead>

            <tbody>

            <c:choose>

                <c:when test="${empty products}">

                    <tr>

                        <td
                            colspan="8"
                            class="product-empty">

                            Chưa có sản phẩm.

                        </td>

                    </tr>

                </c:when>

                <c:otherwise>

                    <c:forEach
                        var="product"
                        items="${products}">

                        <tr>

                            <td>
                                ${product.productid}
                            </td>

                            <td>

                                <c:if
                                    test="${not empty product.images}">

                                    <img
                                        src="${pageContext.request.contextPath}/image?fname=product/${product.images}"
                                        class="product-image"
                                        alt="${product.productname}">

                                </c:if>

                            </td>

                            <td>
                                <strong>
                                    ${product.productname}
                                </strong>
                            </td>

                            <td>
                                ${product.category.categoryname}
                            </td>

                            <td>
                                ${product.price}
                            </td>

                            <td>
                                ${product.quantity}
                            </td>

                            <td>

                                <c:choose>

                                    <c:when test="${product.status == 1}">

                                        <span class="badge bg-success">
                                            Hoạt động
                                        </span>

                                    </c:when>

                                    <c:otherwise>

                                        <span class="badge bg-secondary">
                                            Ẩn
                                        </span>

                                    </c:otherwise>

                                </c:choose>

                            </td>

                            <td class="product-actions">

                                <a
                                    href="${pageContext.request.contextPath}/admin/product/edit?id=${product.productid}"
                                    class="btn btn-sm btn-warning">

                                    Sửa

                                </a>

                                <a
                                    href="${pageContext.request.contextPath}/admin/product/delete?id=${product.productid}"
                                    class="btn btn-sm btn-danger"
                                    onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này?');">

                                    Xóa

                                </a>

                            </td>

                        </tr>

                    </c:forEach>

                </c:otherwise>

            </c:choose>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>