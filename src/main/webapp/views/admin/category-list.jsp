<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="vi">

<head>

    <title>Category Management</title>

</head>

<body>

<div class="card shadow-sm">

    <div class="card-body">

        <!-- HEADER -->
        <div class="d-flex justify-content-between align-items-center mb-4">

            <div>

                <h2 class="mb-1">
                    Category Management
                </h2>

                <p class="text-muted mb-0">
                    Quản lý danh mục sản phẩm
                </p>

            </div>

            <a
                href="${pageContext.request.contextPath}/admin/category/add"
                class="btn btn-primary">

                + Add Category

            </a>

        </div>


        <!-- ERROR -->
        <c:if test="${not empty error}">

            <div class="alert alert-danger">

                ${error}

            </div>

        </c:if>


        <!-- SUCCESS -->
        <c:if test="${not empty message}">

            <div class="alert alert-success">

                ${message}

            </div>

        </c:if>


        <!-- TABLE -->
        <div class="table-responsive">

            <table class="table table-bordered table-hover align-middle">

                <thead class="table-dark">

                    <tr>

                        <th class="text-center">
                            STT
                        </th>

                        <th class="text-center">
                            Images
                        </th>

                        <th>
                            Category Name
                        </th>

                        <th class="text-center">
                            Status
                        </th>

                        <th class="text-center">
                            Action
                        </th>

                    </tr>

                </thead>


                <tbody>

                    <c:choose>

                        <c:when test="${empty listcate}">

                            <tr>

                                <td
                                    colspan="5"
                                    class="text-center text-muted py-5">

                                    Chưa có Category nào.

                                </td>

                            </tr>

                        </c:when>


                        <c:otherwise>

                            <c:forEach
                                items="${listcate}"
                                var="cate"
                                varStatus="STT">

                                <tr>

                                    <!-- STT -->
                                    <td class="text-center">

                                        ${STT.index + 1}

                                    </td>


                                    <!-- IMAGE -->
                                    <td class="text-center">

                                        <c:choose>

                                            <c:when test="${not empty cate.images}">

                                                <c:choose>

                                                    <c:when test="${cate.images.startsWith('http')}">

                                                        <img
                                                            src="${cate.images}"
                                                            width="100"
                                                            height="70"
                                                            class="category-image border">

                                                    </c:when>

                                                    <c:otherwise>

                                                        <img
                                                            src="${pageContext.request.contextPath}/image?fname=${cate.images}"
                                                            width="100"
                                                            height="70"
                                                            class="category-image border">

                                                    </c:otherwise>

                                                </c:choose>

                                            </c:when>


                                            <c:otherwise>

                                                <span class="text-muted">

                                                    No image

                                                </span>

                                            </c:otherwise>

                                        </c:choose>

                                    </td>


                                    <!-- NAME -->
                                    <td>

                                        <strong>

                                            ${cate.categoryname}

                                        </strong>

                                    </td>


                                    <!-- STATUS -->
                                    <td class="text-center">

                                        <c:choose>

                                            <c:when test="${cate.status == 1}">

                                                <span class="badge bg-success">

                                                    Active

                                                </span>

                                            </c:when>


                                            <c:otherwise>

                                                <span class="badge bg-danger">

                                                    Locked

                                                </span>

                                            </c:otherwise>

                                        </c:choose>

                                    </td>


                                    <!-- ACTION -->
                                    <td class="text-center">

                                        <a
                                            href="${pageContext.request.contextPath}/admin/category/edit?id=${cate.categoryid}"
                                            class="btn btn-sm btn-warning">

                                            Edit

                                        </a>


                                        <a
                                            href="${pageContext.request.contextPath}/admin/category/delete?id=${cate.categoryid}"
                                            class="btn btn-sm btn-danger"
                                            onclick="return confirm('Bạn có chắc muốn xóa Category này không?');">

                                            Delete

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

</div>

</body>

</html>