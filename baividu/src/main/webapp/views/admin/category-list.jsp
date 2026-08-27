<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Category Management</title>

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f5f6fa;
    color: #333;
}

.container {
    width: 90%;
    margin: 40px auto;
}

.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
}

.header h1 {
    margin: 0;
    color: #2c3e50;
}

.btn-add {
    text-decoration: none;
    background: #27ae60;
    color: white;
    padding: 10px 18px;
    border-radius: 6px;
    font-weight: bold;
}

.btn-add:hover {
    background: #219150;
}

.table-box {
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.08);
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #34495e;
    color: white;
    padding: 14px;
    text-align: center;
}

td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
    text-align: center;
}

tr:hover {
    background: #f8f9fa;
}

.category-img {
    width: 120px;
    height: 80px;
    object-fit: cover;
    border-radius: 6px;
    border: 1px solid #ddd;
}

.status-active {
    color: #27ae60;
    font-weight: bold;
}

.status-lock {
    color: #e74c3c;
    font-weight: bold;
}

.btn-edit {
    text-decoration: none;
    background: #3498db;
    color: white;
    padding: 7px 12px;
    border-radius: 5px;
    margin-right: 5px;
}

.btn-delete {
    text-decoration: none;
    background: #e74c3c;
    color: white;
    padding: 7px 12px;
    border-radius: 5px;
}

.btn-edit:hover {
    background: #2980b9;
}

.btn-delete:hover {
    background: #c0392b;
}

.empty {
    padding: 30px;
    color: #777;
}

</style>

</head>

<body>

<div class="container">

    <div class="header">

        <h1>Category Management</h1>

        <a class="btn-add"
           href="${pageContext.request.contextPath}/admin/category/add">
            + Add Category
        </a>

    </div>


    <div class="table-box">

        <table>

            <thead>

                <tr>

                    <th>STT</th>

                    <th>Images</th>

                    <th>Category Name</th>

                    <th>Status</th>

                    <th>Action</th>

                </tr>

            </thead>


            <tbody>

                <c:choose>

                    <c:when test="${empty listcate}">

                        <tr>

                            <td colspan="5" class="empty">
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

                                <td>
                                    ${STT.index + 1}
                                </td>


                                <td>

                                    <c:choose>

                                        <c:when test="${not empty cate.images and cate.images.startsWith('http')}">

                                            <img
                                                class="category-img"
                                                src="${cate.images}"
                                                alt="${cate.categoryname}">

                                        </c:when>


                                        <c:when test="${empty cate.images}">

                                            <span>
                                                Không có ảnh
                                            </span>

                                        </c:when>


                                        <c:otherwise>

                                            <img
                                                class="category-img"
                                                src="${pageContext.request.contextPath}/image?fname=${cate.images}"
                                                alt="${cate.categoryname}">

                                        </c:otherwise>

                                    </c:choose>

                                </td>


                                <td>
                                    ${cate.categoryname}
                                </td>


                                <td>

                                    <c:choose>

                                        <c:when test="${cate.status == 1}">

                                            <span class="status-active">
                                                Hoạt động
                                            </span>

                                        </c:when>

                                        <c:otherwise>

                                            <span class="status-lock">
                                                Khóa
                                            </span>

                                        </c:otherwise>

                                    </c:choose>

                                </td>


                                <td>

                                    <a
                                        class="btn-edit"
                                        href="${pageContext.request.contextPath}/admin/category/edit?id=${cate.categoryid}">
                                        Sửa
                                    </a>


                                    <a
                                        class="btn-delete"
                                        href="${pageContext.request.contextPath}/admin/category/delete?id=${cate.categoryid}"
                                        onclick="return confirm('Bạn có chắc muốn xóa Category này?');">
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