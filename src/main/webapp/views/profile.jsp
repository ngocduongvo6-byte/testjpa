<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html lang="vi">

<head>

    <meta charset="UTF-8">

    <title>Thông tin cá nhân</title>

</head>

<body>

<div class="container py-5">

    <div class="row justify-content-center">

        <div class="col-md-8 col-lg-7">

            <div class="card shadow-sm">

                <!-- =========================
                     HEADER
                ========================== -->

                <div class="card-header">

                    <h4 class="mb-0">
                        Thông tin cá nhân
                    </h4>

                </div>


                <div class="card-body">

                    <!-- =========================
                         SUCCESS MESSAGE
                    ========================== -->

                    <c:if test="${not empty message}">

                        <div class="alert alert-success">

                            <c:out value="${message}" />

                        </div>

                    </c:if>


                    <!-- =========================
                         SERVER GENERAL ERROR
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
                        action="${pageContext.request.contextPath}/profile/update"
                        method="post"
                        enctype="multipart/form-data"
                        onsubmit="return validateProfileForm();">


                        <!-- =========================
                             USERNAME
                        ========================== -->

                        <div class="mb-3">

                            <label
                                class="form-label">

                                Tên tài khoản

                            </label>

                            <input
                                type="text"
                                class="form-control"
                                value="${user.username}"
                                readonly>

                        </div>


                        <!-- =========================
                             EMAIL
                        ========================== -->

                        <div class="mb-3">

                            <label
                                class="form-label">

                                Email

                            </label>

                            <input
                                type="email"
                                class="form-control"
                                value="${user.email}"
                                readonly>

                        </div>


                        <!-- =========================
                             FULL NAME
                        ========================== -->

                        <div class="mb-3">

                            <label
                                for="fullname"
                                class="form-label">

                                Họ và tên

                                <span class="text-danger">
                                    *
                                </span>

                            </label>

                            <input
                                type="text"
                                class="form-control"
                                id="fullname"
                                name="fullname"
                                value="${user.fullname}"
                                minlength="2"
                                maxlength="100"
                                required>

                            <div
                                id="fullnameError"
                                class="invalid-feedback">

                                <c:out
                                    value="${errors.fullname}" />

                            </div>

                        </div>


                        <!-- =========================
                             PHONE
                        ========================== -->

                        <div class="mb-3">

                            <label
                                for="phone"
                                class="form-label">

                                Số điện thoại

                                <span class="text-danger">
                                    *
                                </span>

                            </label>

                            <input
                                type="text"
                                class="form-control"
                                id="phone"
                                name="phone"
                                value="${user.phone}"
                                maxlength="15"
                                required>

                            <div
                                id="phoneError"
                                class="invalid-feedback">

                                <c:out
                                    value="${errors.phone}" />

                            </div>

                        </div>


                        <!-- =========================
                             CURRENT IMAGE
                        ========================== -->

                        <div class="mb-3">

                            <label class="form-label">

                                Ảnh hiện tại

                            </label>

                            <div>

                                <c:choose>

                                    <c:when
                                        test="${not empty user.images}">

                                        <img
                                            src="${pageContext.request.contextPath}/image?fname=${user.images}"
                                            alt="Ảnh đại diện"
                                            class="img-thumbnail"
                                            style="
                                                width: 150px;
                                                height: 150px;
                                                object-fit: cover;
                                            ">

                                    </c:when>

                                    <c:otherwise>

                                        <div
                                            class="border rounded d-flex align-items-center justify-content-center text-muted"
                                            style="
                                                width: 150px;
                                                height: 150px;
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

                        <div class="mb-4">

                            <label
                                for="images"
                                class="form-label">

                                Thay đổi ảnh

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

                                Có thể bỏ trống nếu không muốn
                                thay đổi ảnh.

                                <br>

                                Định dạng:
                                JPG, JPEG, PNG, GIF, WEBP.

                                <br>

                                Dung lượng tối đa: 5MB.

                            </div>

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
                                href="${pageContext.request.contextPath}/"
                                class="btn btn-secondary">

                                Quay lại

                            </a>

                        </div>

                    </form>

                </div>

            </div>

        </div>

    </div>

</div>


<!-- =========================
     VALIDATION JS
========================== -->

<script
    src="${pageContext.request.contextPath}/assets/js/validation.js">
</script>


<!-- =========================
     SERVER ERROR -> CLIENT UI
========================== -->

<c:if test="${not empty errors.fullname}">

<script>

    showError(
        "fullname",
        "${errors.fullname}"
    );

</script>

</c:if>


<c:if test="${not empty errors.phone}">

<script>

    showError(
        "phone",
        "${errors.phone}"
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