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
        Chi tiết sản phẩm
    </title>

    <style>

        .product-detail-page {
            padding: 35px 0;
        }

        .product-detail-page .detail-box {
            border: 1px solid #e5e5e5;
            border-radius: 14px;
            padding: 30px;
            background: #fff;
        }

        .product-detail-page .detail-image {
            width: 100%;
            height: 450px;
            object-fit: contain;
            border-radius: 10px;
            background: #f7f7f7;
        }

        .product-detail-page .no-image {
            height: 450px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f5f5f5;
            border-radius: 10px;
            color: #777;
        }

        .product-detail-page .product-title {
            font-size: 30px;
            font-weight: 700;
            margin-bottom: 20px;
        }

        .product-detail-page .product-price {
            font-size: 28px;
            font-weight: 700;
            margin: 20px 0;
        }

        .product-detail-page .info-row {
            padding: 10px 0;
            border-bottom: 1px solid #eee;
        }

        .product-detail-page .description {
            margin-top: 25px;
            line-height: 1.7;
        }

    </style>

</head>

<body>

<div class="product-detail-page">

    <div class="container">

        <div class="detail-box">

            <div class="row g-4">

                <!-- IMAGE -->

                <div class="col-lg-6">

                    <c:choose>

                        <c:when test="${not empty product.images}">

                            <img
                                class="detail-image"
                                src="${pageContext.request.contextPath}/image?fname=product/${product.images}"
                                alt="${product.productname}">

                        </c:when>

                        <c:otherwise>

                            <div class="no-image">
                                Không có hình ảnh
                            </div>

                        </c:otherwise>

                    </c:choose>

                </div>


                <!-- INFORMATION -->

                <div class="col-lg-6">

                    <h1 class="product-title">

                        <c:out
                            value="${product.productname}" />

                    </h1>


                    <div class="info-row">

                        <strong>Danh mục:</strong>

                        <c:out
                            value="${product.category.categoryname}" />

                    </div>


                    <div class="info-row">

                        <strong>Số lượng:</strong>

                        ${product.quantity}

                    </div>


                    <div class="info-row">

                        <strong>Trạng thái:</strong>

                        <c:choose>

                            <c:when test="${product.status == 1}">
                                Đang bán
                            </c:when>

                            <c:otherwise>
                                Ngừng bán
                            </c:otherwise>

                        </c:choose>

                    </div>


                    <div class="product-price">

                        <fmt:formatNumber
                            value="${product.price}"
                            type="number"
                            maxFractionDigits="0" />

                        VNĐ

                    </div>


                    <a
                        href="${pageContext.request.contextPath}/product"
                        class="btn btn-dark">

                        Quay lại sản phẩm

                    </a>

                </div>

            </div>


            <!-- DESCRIPTION -->

            <div class="description">

                <h4>
                    Mô tả sản phẩm
                </h4>

                <c:choose>

                    <c:when test="${not empty product.description}">

                        <p>
                            <c:out
                                value="${product.description}" />
                        </p>

                    </c:when>

                    <c:otherwise>

                        <p class="text-muted">
                            Chưa có mô tả.
                        </p>

                    </c:otherwise>

                </c:choose>

            </div>

        </div>

    </div>

</div>

</body>

</html>