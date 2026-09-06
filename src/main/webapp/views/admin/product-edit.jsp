<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>

    <title>Sửa sản phẩm</title>

    <style>

        .product-edit-page {
            max-width: 850px;
            margin: 35px auto;
        }

        .product-edit-card {
            background: #fff;
            border: 1px solid #dee2e6;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,.07);
        }

        .product-edit-title {
            font-weight: 600;
            margin-bottom: 25px;
        }

        .product-edit-page .form-label {
            font-weight: 500;
        }

        .product-edit-page .form-control,
        .product-edit-page .form-select {
            border-radius: 8px;
        }

        .field-error {
            min-height: 20px;
            margin-top: 4px;
            font-size: 13px;
        }

        .current-image {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #dee2e6;
            margin-top: 10px;
        }

        .form-actions {
            margin-top: 25px;
            display: flex;
            gap: 10px;
        }

    </style>

</head>

<body>

<div class="container product-edit-page">

    <div class="product-edit-card">

        <h2 class="product-edit-title">
            Sửa sản phẩm
        </h2>

        <c:if test="${not empty errors}">

            <div class="alert alert-danger">

                Vui lòng kiểm tra lại thông tin.

            </div>

        </c:if>

        <form
            action="${pageContext.request.contextPath}/admin/product/update"
            method="post"
            enctype="multipart/form-data"
            onsubmit="return validateProductForm();">


            <!-- PRODUCT ID -->

            <input
                type="hidden"
                name="productid"
                value="${product.productid}">


            <div class="row">

                <!-- NAME -->

                <div class="col-md-12 mb-3">

                    <label class="form-label">
                        Tên sản phẩm
                    </label>

                    <input
                        type="text"
                        id="productname"
                        name="productname"
                        class="form-control"
                        value="${product.productname}"
                        maxlength="150">

                    <div
                        id="productnameError"
                        class="text-danger field-error">

                        ${errors.productname}

                    </div>

                </div>


                <!-- CATEGORY -->

                <div class="col-md-6 mb-3">

                    <label class="form-label">
                        Danh mục
                    </label>

                    <select
                        id="categoryid"
                        name="categoryid"
                        class="form-select">

                        <option value="">
                            -- Chọn danh mục --
                        </option>

                        <c:forEach
                            var="category"
                            items="${categories}">

                            <option
                                value="${category.categoryid}"
                                ${category.categoryid == product.category.categoryid ? 'selected' : ''}>

                                ${category.categoryname}

                            </option>

                        </c:forEach>

                    </select>

                    <div
                        id="categoryidError"
                        class="text-danger field-error">

                        ${errors.categoryid}

                    </div>

                </div>


                <!-- PRICE -->

                <div class="col-md-6 mb-3">

                    <label class="form-label">
                        Giá
                    </label>

                    <input
                        type="number"
                        id="price"
                        name="price"
                        class="form-control"
                        value="${product.price}"
                        min="0"
                        step="0.01">

                    <div
                        id="priceError"
                        class="text-danger field-error">

                        ${errors.price}

                    </div>

                </div>


                <!-- QUANTITY -->

                <div class="col-md-6 mb-3">

                    <label class="form-label">
                        Số lượng
                    </label>

                    <input
                        type="number"
                        id="quantity"
                        name="quantity"
                        class="form-control"
                        value="${product.quantity}"
                        min="0">

                    <div
                        id="quantityError"
                        class="text-danger field-error">

                        ${errors.quantity}

                    </div>

                </div>


                <!-- STATUS -->

                <div class="col-md-6 mb-3">

                    <label class="form-label">
                        Trạng thái
                    </label>

                    <select
                        id="status"
                        name="status"
                        class="form-select">

                        <option
                            value="1"
                            ${product.status == 1 ? 'selected' : ''}>

                            Hoạt động

                        </option>

                        <option
                            value="0"
                            ${product.status == 0 ? 'selected' : ''}>

                            Ẩn

                        </option>

                    </select>

                    <div
                        id="statusError"
                        class="text-danger field-error">

                        ${errors.status}

                    </div>

                </div>


                <!-- IMAGE -->

                <div class="col-md-12 mb-3">

                    <label class="form-label">
                        Hình ảnh mới
                    </label>

                    <input
                        type="file"
                        id="images"
                        name="images"
                        class="form-control"
                        accept=".jpg,.jpeg,.png,.gif,.webp">

                    <div
                        id="imagesError"
                        class="text-danger field-error">

                        ${errors.images}

                    </div>

                    <small class="text-muted">
                        Nếu không chọn ảnh mới thì ảnh hiện tại được giữ nguyên.
                    </small>

                    <c:if
                        test="${not empty product.images}">

                        <div>

                            <p class="mt-3 mb-1">
                                Ảnh hiện tại:
                            </p>

                            <img
                                src="${pageContext.request.contextPath}/image?fname=product/${product.images}"
                                class="current-image"
                                alt="${product.productname}">

                        </div>

                    </c:if>

                </div>


                <!-- DESCRIPTION -->

                <div class="col-md-12 mb-3">

                    <label class="form-label">
                        Mô tả
                    </label>

                    <textarea
                        id="description"
                        name="description"
                        class="form-control"
                        rows="5">${product.description}</textarea>

                </div>

            </div>


            <div class="form-actions">

                <button
                    type="submit"
                    class="btn btn-primary">

                    Cập nhật

                </button>

                <a
                    href="${pageContext.request.contextPath}/admin/products"
                    class="btn btn-secondary">

                    Quay lại

                </a>

            </div>

        </form>

    </div>

</div>

<script
    src="${pageContext.request.contextPath}/assets/js/validation.js">
</script>

</body>
</html>