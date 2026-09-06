<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <title>Đăng nhập</title>

    <style>
        .login-page {
            max-width: 450px;
            margin: 50px auto;
        }

        .login-card {
            background: #fff;
            border: 1px solid #dee2e6;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,.08);
        }

        .login-title {
            text-align: center;
            margin-bottom: 25px;
            font-weight: 600;
        }

        .login-page .form-label {
            font-weight: 500;
        }

        .login-page .form-control {
            border-radius: 8px;
            padding: 10px 12px;
        }

        .login-page .form-control:focus {
            border-color: #86b7fe;
            box-shadow: 0 0 0 .2rem rgba(13,110,253,.12);
        }

        .login-btn {
            width: 100%;
            border-radius: 8px;
            padding: 10px;
            font-weight: 500;
        }

        .login-links {
            text-align: center;
            margin-top: 20px;
        }

        .login-links a {
            text-decoration: none;
        }

        .login-links a:hover {
            text-decoration: underline;
        }

        .login-error {
            font-size: 14px;
            margin-top: 5px;
        }
    </style>

</head>

<body>

<div class="login-page">

    <div class="login-card">

        <h3 class="login-title">
            Đăng nhập
        </h3>

        <% if (request.getAttribute("error") != null) { %>

            <div class="alert alert-danger">
                ${error}
            </div>

        <% } %>

        <% if (request.getAttribute("success") != null) { %>

            <div class="alert alert-success">
                ${success}
            </div>

        <% } %>

        <form
            action="${pageContext.request.contextPath}/login"
            method="post"
            onsubmit="return validateLoginForm();">

            <div class="mb-3">

                <label class="form-label">
                    Tên đăng nhập
                </label>

                <input
                    type="text"
                    id="username"
                    name="username"
                    class="form-control"
                    value="${param.username}"
                    placeholder="Nhập tên đăng nhập">

                <div
                    id="usernameError"
                    class="text-danger login-error">
                </div>

            </div>

            <div class="mb-3">

                <label class="form-label">
                    Mật khẩu
                </label>

                <input
                    type="password"
                    id="password"
                    name="password"
                    class="form-control"
                    placeholder="Nhập mật khẩu">

                <div
                    id="passwordError"
                    class="text-danger login-error">
                </div>

            </div>

            <button
                type="submit"
                class="btn btn-primary login-btn">

                Đăng nhập

            </button>

        </form>

        <div class="login-links">

            <div class="mb-2">
                <a href="${pageContext.request.contextPath}/forgot-password">
                    Quên mật khẩu?
                </a>
            </div>

            <div>
                Chưa có tài khoản?

                <a href="${pageContext.request.contextPath}/register">
                    Đăng ký
                </a>
            </div>

        </div>

    </div>

</div>

<script
    src="${pageContext.request.contextPath}/assets/js/validation.js">
</script>

</body>
</html>