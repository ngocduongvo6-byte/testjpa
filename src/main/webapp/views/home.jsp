<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<%@ taglib prefix="fmt"
    uri="jakarta.tags.fmt"%>

<!DOCTYPE html>

<html>

<head>

    <title>
        Trang chủ
    </title>

    <style>

        .home-page {
            padding: 35px 0;
        }

        .home-page .home-title {
            text-align: center;
            font-size: 30px;
            font-weight: 700;
            margin-bottom: 35px;
        }

        .home-page .product-card {
            height: 100%;
            border: 1px solid #e5e5e5;
            border-radius: 12px;
            overflow: hidden;
            background: #fff;
            transition: 0.2s;
        }

        .home-page .product-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        }

        .home-page .product-image {
            width: 100%;
            height: 220px;
            object-fit: cover;
        }

        .home-page .no-image {
            height: 220px;
            background: #f5f5f5;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #777;
        }

        .home-page .product-body {
            padding: 18px;
        }

        .home-page .product-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .home-page .product-price {
            font-size: 19px;
            font-weight: 700;
            margin: 12px 0;
        }

        .home-page .view-all {
            text-align: center;
            margin-top: 35px;
        }

    </style>

</head>

<body>

<div class="home-page">

    <div class="container">

        <h2 class="home-title">
            10 sản phẩm mới nhất
        </h2>


        <div class="row g-4">

            <c:choose>

                <c:when test="${not empty products}">

                    <c:forEach
                        var="product"
                        items="${products}">

                        <div class="col-lg-3 col-md-4 col-sm-6">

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


                                    <div class="text-muted">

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
                                        class="btn btn-dark w-100">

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


        <div class="view-all">

            <a
                href="${pageContext.request.contextPath}/product"
                class="btn btn-outline-dark">

                Xem tất cả sản phẩm

            </a>

        </div>

    </div>

</div>

</body>

</html>