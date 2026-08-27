<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Thêm Category</title>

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

    box-shadow:
        0 4px 15px rgba(0,0,0,0.1);
}

h1 {
    text-align: center;
    color: #2c3e50;
    margin-bottom: 30px;
}

.error {
    background: #ffe6e6;
    color: #c0392b;

    padding: 12px;

    border-radius: 5px;

    margin-bottom: 20px;
}

.form-group {
    margin-bottom: 20px;
}

.form-group > label {
    display: block;

    margin-bottom: 8px;

    font-weight: bold;
}

input[type="text"] {
    width: 100%;

    padding: 11px;

    border: 1px solid #ccc;

    border-radius: 6px;

    font-size: 14px;
}

input[type="text"]:focus {
    outline: none;

    border-color: #3498db;
}

.status {
    display: flex;

    gap: 25px;
}

.status-item {
    display: flex;

    align-items: center;

    gap: 5px;
}

.status-item label {
    font-weight: normal;
}

.buttons {
    display: flex;

    justify-content: space-between;

    margin-top: 30px;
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
    background: #27ae60;

    color: white;
}

.btn-save:hover {
    background: #219150;
}

.btn-back {
    background: #7f8c8d;

    color: white;
}

.btn-back:hover {
    background: #636e72;
}

</style>

</head>

<body>

<div class="container">

    <div class="form-box">

        <h1>Thêm Category</h1>


        <!-- =========================
             HIỂN THỊ LỖI
             ========================= -->

        <%

            String error =
                (String) request.getAttribute("error");

            if (error != null) {

        %>

            <div class="error">

                <%= error %>

            </div>

        <%

            }

        %>


        <!-- =========================
             FORM
             ========================= -->

        <form
            action="${pageContext.request.contextPath}/admin/category/insert"
            method="post">


            <!-- CATEGORY NAME -->

            <div class="form-group">

                <label for="categoryname">

                    Category Name

                </label>

                <input
                    type="text"
                    id="categoryname"
                    name="categoryname"
                    placeholder="Nhập tên Category"
                    required>

            </div>


            <!-- IMAGES -->

            <div class="form-group">

                <label for="images">

                    Link Images

                </label>

                <input
                    type="text"
                    id="images"
                    name="images"
                    placeholder="Ví dụ: iphone.jpg">

            </div>


            <!-- STATUS -->

            <div class="form-group">

                <label>

                    Status

                </label>


                <div class="status">


                    <!-- ACTIVE -->

                    <div class="status-item">

                        <input
                            type="radio"
                            id="active"
                            name="status"
                            value="1"
                            checked>

                        <label for="active">

                            Hoạt động

                        </label>

                    </div>


                    <!-- INACTIVE -->

                    <div class="status-item">

                        <input
                            type="radio"
                            id="inactive"
                            name="status"
                            value="0">

                        <label for="inactive">

                            Khóa

                        </label>

                    </div>


                </div>

            </div>


            <!-- BUTTONS -->

            <div class="buttons">


                <a
                    class="btn btn-back"
                    href="${pageContext.request.contextPath}/admin/categories">

                    Quay lại

                </a>


                <button
                    class="btn btn-save"
                    type="submit">

                    Thêm Category

                </button>


            </div>


        </form>

    </div>

</div>

</body>

</html>