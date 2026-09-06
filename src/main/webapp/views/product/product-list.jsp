<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html>

<head>

    <title>Sản phẩm</title>

    <style>

        .product-page {
            padding: 30px 0;
        }

        .product-page .page-title {
            margin-bottom: 30px;
            font-weight: 700;
        }

        .product-page .product-card {
            height: 100%;
            border: 1px solid #e5e5e5;
            border-radius: 12px;
            overflow: hidden;
            background: #fff;
            transition: 0.2s;
        }

        .product-page .product-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        }

        .product-page .product-image {
            width: 100%;
            height: 220px;
            object-fit: cover;
        }

        .product-page .no-image {
            height: 220px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f5f5f5;
            color: #777;
        }

        .product-page .product-body {
            padding: 18px;
        }

        .product-page .product-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .product-page .product-category {
            font-size: 14px;
            color: #777;
            margin-bottom: 10px;
        }

        .product-page .product-price {
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 15px;
        }

        .product-page .product-button {
            width: 100%;
        }

        .product-page .pagination {
            margin-top: 35px;
        }

    </style>

</head>

<body>

<div class="product-page">

    <div class="container">

        <h2 class="page-title">
            Danh sách sản phẩm
        </h2>

        <div class="row g-4">

            <c:choose>

                <c:when test="${not empty products}">

                    <c:forEach
                        var="product"
                        items="${products}">

                        <div class="col-lg-4 col-md-6">

                            <div class="product-card">

                                <c:choose>

                                    <c:when test="${not empty product.images}">

                                        <img
                                            class="product-image"
                                            src="${pageContext.request.contextPath}/image?fname=product/${product.images}"
                                            alt="${product.productname}">

                                    </c:when>

                                    <c:otherwise>

                                        <div class="no-image">
                                            Không có hình ảnh
                                        </div>

                                    </c:otherwise>

                                </c:choose>


                                <div class="product-body">

                                    <div class="product-name">

                                        <c:out
                                            value="${product.productname}" />

                                    </div>


                                    <div class="product-category">

                                        Danh mục:

                                        <c:out
                                            value="${product.category.categoryname}" />

                                    </div>


                                    <div class="product-price">

                                        <fmt:formatNumber
                                            value="${product.price}"
                                            type="number"
                                            maxFractionDigits="0" />

                                        VNĐ

                                    </div>


                                    <a
                                        href="${pageContext.request.contextPath}/product/detail?id=${product.productid}"
                                        class="btn btn-dark product-button">

                                        Xem chi tiết

                                    </a>

                                </div>

                            </div>

                        </div>

                    </c:forEach>

                </c:when>


                <c:otherwise>

                    <div class="col-12">

                        <div class="alert alert-info">
                            Chưa có sản phẩm.
                        </div>

                    </div>

                </c:otherwise>

            </c:choose>

        </div>


        <c:if test="${totalPages > 1}">

            <nav
                class="pagination"
                aria-label="Product pagination">

                <ul class="pagination justify-content-center">

                    <c:if test="${currentPage > 1}">

                        <li class="page-item">

                            <a
                                class="page-link"
                                href="${pageContext.request.contextPath}/product?page=${currentPage - 1}">

                                Trước

                            </a>

                        </li>

                    </c:if>


                    <c:forEach
                        begin="1"
                        end="${totalPages}"
                        var="i">

                        <li
                            class="page-item ${i == currentPage ? 'active' : ''}">

                            <a
                                class="page-link"
                                href="${pageContext.request.contextPath}/product?page=${i}">

                                ${i}

                            </a>

                        </li>

                    </c:forEach>


                    <c:if test="${currentPage < totalPages}">

                        <li class="page-item">

                            <a
                                class="page-link"
                                href="${pageContext.request.contextPath}/product?page=${currentPage + 1}">

                                Sau

                            </a>

                        </li>

                    </c:if>

                </ul>

            </nav>

        </c:if>

    </div>

</div>

</body>

</html>