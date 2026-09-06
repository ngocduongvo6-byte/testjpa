<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Sửa danh mục</title>

</head>

<body>

<div class="container py-4">

    <div class="row justify-content-center">

        <div class="col-md-8 col-lg-7">

            <div class="card shadow-sm">

                <!-- =========================
                     HEADER
                ========================== -->

                <div class="card-header">

                    <h4 class="mb-0">
                        Sửa danh mục
                    </h4>

                </div>


                <div class="card-body">

                    <!-- =========================
                         SERVER ERROR CHUNG
                    ========================== -->

                    <c:if test="${not empty error}">

                        <div class="alert alert-danger">

                            <c:out value="${error}" />

                        </div>

                    </c:if>


                    <!-- =========================
                         FORM
                    ========================== -->

                    <form
                        action="${pageContext.request.contextPath}/admin/category/update"
                        method="post"
                        enctype="multipart/form-data"
                        onsubmit="return validateCategoryForm();">


                        <!-- =========================
                             CATEGORY ID
                        ========================== -->

                        <input
                            type="hidden"
                            id="categoryid"
                            name="categoryid"
                            value="${cate.categoryid}">


                        <!-- =========================
                             CATEGORY NAME
                        ========================== -->

                        <div class="mb-3">

                            <label
                                for="categoryname"
                                class="form-label">

                                Tên danh mục

                                <span class="text-danger">
                                    *
                                </span>

                            </label>


                            <input
                                type="text"
                                class="form-control"
                                id="categoryname"
                                name="categoryname"
                                value="${cate.categoryname}"
                                minlength="2"
                                maxlength="100"
                                required>


                            <!--
                                Lỗi Client:
                                validation.js sẽ ghi vào đây.

                                Lỗi Server:
                                Controller truyền
                                errors.categoryname
                                vào đây.
                            -->

                            <div
                                id="categorynameError"
                                class="invalid-feedback">

                                <c:out
                                    value="${errors.categoryname}" />

                            </div>

                        </div>


                        <!-- =========================
                             CURRENT IMAGE
                        ========================== -->

                        <div class="mb-3">

                            <label class="form-label">

                                Hình ảnh hiện tại

                            </label>


                            <div>

                                <c:choose>

                                    <c:when
                                        test="${not empty cate.images}">

                                        <img
                                            src="${pageContext.request.contextPath}/image?fname=${cate.images}"
                                            alt="Ảnh danh mục"
                                            class="img-thumbnail"
                                            style="
                                                width: 160px;
                                                height: 160px;
                                                object-fit: cover;
                                            ">

                                    </c:when>


                                    <c:otherwise>

                                        <div
                                            class="border rounded d-flex align-items-center justify-content-center text-muted"
                                            style="
                                                width: 160px;
                                                height: 160px;
                                            ">

                                            Chưa có ảnh

                                        </div>

                                    </c:otherwise>

                                </c:choose>

                            </div>

                        </div>


                        <!-- =========================
                             NEW IMAGE
                        ========================== -->

                        <div class="mb-3">

                            <label
                                for="images"
                                class="form-label">

                                Thay đổi hình ảnh

                            </label>


                            <input
                                type="file"
                                class="form-control"
                                id="images"
                                name="images"
                                accept=".jpg,.jpeg,.png,.gif,.webp">


                            <!--
                                Server validation:
                                errors.images
                            -->

                            <div
                                id="imagesError"
                                class="invalid-feedback">

                                <c:out
                                    value="${errors.images}" />

                            </div>


                            <div class="form-text">

                                Có thể bỏ trống nếu không muốn
                                thay đổi hình ảnh.

                                <br>

                                Định dạng:
                                JPG, JPEG, PNG, GIF, WEBP.

                                <br>

                                Kích thước tối đa: 5MB.

                            </div>

                        </div>


                        <!-- =========================
                             STATUS
                        ========================== -->

                        <div class="mb-3">

                            <label
                                for="status"
                                class="form-label">

                                Trạng thái

                            </label>


                            <select
                                class="form-select"
                                id="status"
                                name="status">

                                <option
                                    value="1"
                                    ${cate.status == 1 ? 'selected' : ''}>

                                    Hoạt động

                                </option>


                                <option
                                    value="0"
                                    ${cate.status == 0 ? 'selected' : ''}>

                                    Không hoạt động

                                </option>

                            </select>

                        </div>


                        <!-- =========================
                             BUTTON
                        ========================== -->

                        <div class="d-flex gap-2">

                            <button
                                type="submit"
                                class="btn btn-primary">

                                Cập nhật

                            </button>


                            <a
                                href="${pageContext.request.contextPath}/admin/categories"
                                class="btn btn-secondary">

                                Hủy

                            </a>

                        </div>

                    </form>

                </div>

            </div>

        </div>

    </div>

</div>


<!-- =========================
     VALIDATION JAVASCRIPT
========================== -->

<script
    src="${pageContext.request.contextPath}/assets/js/validation.js">
</script>


<!--
    Nếu Server trả về lỗi validation,
    tự động hiển thị input lỗi bằng Bootstrap.
-->

<c:if test="${not empty errors.categoryname}">

<script>

    showError(
        "categoryname",
        "${errors.categoryname}"
    );

</script>

</c:if>


<c:if test="${not empty errors.images}">

<script>

    showError(
        "images",
        "${errors.images}"
    );

</script>

</c:if>


</body>

</html>