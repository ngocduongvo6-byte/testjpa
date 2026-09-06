<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>

    <title>Thêm sản phẩm</title>

    <style>

        .product-form-page {
            max-width: 850px;
            margin: 35px auto;
        }

        .product-form-card {
            background: #fff;
            border: 1px solid #dee2e6;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,.07);
        }

        .product-form-title {
            font-weight: 600;
            margin-bottom: 25px;
        }

        .product-form-page .form-label {
            font-weight: 500;
        }

        .product-form-page .form-control,
        .product-form-page .form-select {
            border-radius: 8px;
        }

        .field-error {
            min-height: 20px;
            margin-top: 4px;
            font-size: 13px;
        }

        .form-actions {
            margin-top: 25px;
            display: flex;
            gap: 10px;
        }

    </style>

</head>

<body>

<div class="container product-form-page">

    <div class="product-form-card">

        <h2 class="product-form-title">
            Thêm sản phẩm
        </h2>

        <c:if test="${not empty errors}">

            <div class="alert alert-danger">

                Vui lòng kiểm tra lại thông tin.

            </div>

        </c:if>

        <form
            action="${pageContext.request.contextPath}/admin/product/insert"
            method="post"
            enctype="multipart/form-data"
            onsubmit="return validateProductForm();">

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
                        value="${param.productname}"
                        maxlength="150"
                        placeholder="Nhập tên sản phẩm">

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
                                ${param.categoryid == category.categoryid ? 'selected' : ''}>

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
                        value="${param.price}"
                        min="0"
                        step="0.01"
                        placeholder="0">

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
                        value="${param.quantity}"
                        min="0"
                        placeholder="0">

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

                        <option value="1">
                            Hoạt động
                        </option>

                        <option value="0">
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
                        Hình ảnh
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
                        JPG, JPEG, PNG, GIF, WEBP — tối đa 5MB.
                    </small>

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
                        rows="5"
                        placeholder="Nhập mô tả sản phẩm">${param.description}</textarea>

                </div>

            </div>


            <div class="form-actions">

                <button
                    type="submit"
                    class="btn btn-primary">

                    Thêm sản phẩm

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