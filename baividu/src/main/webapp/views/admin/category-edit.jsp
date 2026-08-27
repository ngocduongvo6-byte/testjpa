<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Edit Category</title>

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f5f6fa;
}

.container {
    width: 550px;
    margin: 50px auto;
}

.form-box {
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

h1 {
    text-align: center;
    color: #2c3e50;
    margin-bottom: 30px;
}

.form-group {
    margin-bottom: 20px;
}

label {
    display: block;
    margin-bottom: 8px;
    font-weight: bold;
}

input[type="text"],
input[type="file"] {
    width: 100%;
    padding: 11px;
    border: 1px solid #ccc;
    border-radius: 6px;
}

input[readonly] {
    background: #eee;
}

.current-image {
    margin-top: 10px;
}

.current-image img {
    width: 150px;
    height: 100px;
    object-fit: cover;
    border-radius: 6px;
    border: 1px solid #ddd;
}

.status {
    display: flex;
    gap: 25px;
}

.status label {
    font-weight: normal;
    display: inline;
}

.buttons {
    display: flex;
    justify-content: space-between;
    margin-top: 25px;
}

.btn {
    border: none;
    padding: 11px 20px;
    border-radius: 6px;
    cursor: pointer;
    text-decoration: none;
    font-size: 15px;
}

.btn-save {
    background: #3498db;
    color: white;
}

.btn-back {
    background: #7f8c8d;
    color: white;
}

.btn-save:hover {
    background: #2980b9;
}

.btn-back:hover {
    background: #636e72;
}

</style>

</head>

<body>

<div class="container">

    <div class="form-box">

        <h1>Sửa Category</h1>


        <form
            action="${pageContext.request.contextPath}/admin/category/update"
            method="post"
            enctype="multipart/form-data">


            <!-- ID -->

            <div class="form-group">

                <label for="categoryid">
                    Category ID
                </label>

                <input
                    type="text"
                    id="categoryid"
                    name="categoryid"
                    value="${cate.categoryid}"
                    readonly>

            </div>


            <!-- CATEGORY NAME -->

            <div class="form-group">

                <label for="categoryname">
                    Category Name
                </label>

                <input
                    type="text"
                    id="categoryname"
                    name="categoryname"
                    value="${cate.categoryname}"
                    required>

            </div>


            <!-- IMAGE LINK -->

            <div class="form-group">

                <label for="images">
                    Link Images
                </label>

                <input
                    type="text"
                    id="images"
                    name="images"
                    value="${cate.images}"
                    placeholder="https://example.com/image.jpg">


                <div class="current-image">

                    <p>Ảnh hiện tại:</p>

                    <img
                        src="${cate.images}"
                        alt="${cate.categoryname}"
                        onerror="this.style.display='none';">

                </div>

            </div>


            <!-- UPLOAD IMAGE -->

            <div class="form-group">

                <label for="images1">
                    Thay ảnh mới
                </label>

                <input
                    type="file"
                    id="images1"
                    name="images1"
                    accept="image/*">

            </div>


            <!-- STATUS -->

            <div class="form-group">

                <label>
                    Status
                </label>

                <div class="status">

                    <div>

                        <input
                            type="radio"
                            id="active"
                            name="status"
                            value="1"
                            ${cate.status == 1 ? 'checked' : ''}>

                        <label for="active">
                            Hoạt động
                        </label>

                    </div>


                    <div>

                        <input
                            type="radio"
                            id="locked"
                            name="status"
                            value="0"
                            ${cate.status == 0 ? 'checked' : ''}>

                        <label for="locked">
                            Khóa
                        </label>

                    </div>

                </div>

            </div>


            <!-- BUTTON -->

            <div class="buttons">

                <a
                    class="btn btn-back"
                    href="${pageContext.request.contextPath}/admin/categories">
                    Quay lại
                </a>

                <button
                    class="btn btn-save"
                    type="submit">
                    Cập nhật
                </button>

            </div>

        </form>

    </div>

</div>

</body>

</html>