<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Thêm danh mục</title>

</head>

<body>

<div class="container py-4">

    <div class="row justify-content-center">

        <div class="col-md-8">

            <div class="card shadow-sm">

                <div class="card-header">

                    <h4 class="mb-0">
                        Thêm danh mục
                    </h4>

                </div>

                <div class="card-body">

                    <!-- ERROR CHUNG -->

                    <c:if test="${not empty error}">

                        <div class="alert alert-danger">

                            ${error}

                        </div>

                    </c:if>


                    <form
                        action="${pageContext.request.contextPath}/admin/category/insert"
                        method="post"
                        enctype="multipart/form-data"
                        onsubmit="return validateCategoryForm();">


                        <!-- CATEGORY NAME -->

                        <div class="mb-3">

                            <label
                                for="categoryname"
                                class="form-label">

                                Tên danh mục
                                <span class="text-danger">*</span>

                            </label>

                            <input
                                type="text"
                                class="form-control"
                                id="categoryname"
                                name="categoryname"
                                value="${param.categoryname}"
                                minlength="2"
                                maxlength="100"
                                required>

                            <div
                                id="categorynameError"
                                class="invalid-feedback">

                                <c:out
                                    value="${errors.categoryname}" />

                            </div>

                        </div>


                        <!-- IMAGE -->

                        <div class="mb-3">

                            <label
                                for="images"
                                class="form-label">

                                Hình ảnh

                            </label>

                            <input
                                type="file"
                                class="form-control"
                                id="images"
                                name="images"
                                accept=".jpg,.jpeg,.png,.gif,.webp">

                            <div
                                id="imagesError"
                                class="invalid-feedback">

                                <c:out
                                    value="${errors.images}" />

                            </div>

                            <div class="form-text">

                                JPG, JPEG, PNG, GIF, WEBP.
                                Tối đa 5MB.

                            </div>

                        </div>


                        <!-- STATUS -->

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
                                    selected>

                                    Hoạt động

                                </option>

                                <option value="0">

                                    Không hoạt động

                                </option>

                            </select>

                        </div>


                        <!-- BUTTON -->

                        <div class="d-flex gap-2">

                            <button
                                type="submit"
                                class="btn btn-primary">

                                Thêm danh mục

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


<script
    src="${pageContext.request.contextPath}/assets/js/validation.js">
</script>

</body>

</html>