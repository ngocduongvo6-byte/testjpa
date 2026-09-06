<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <title>Quên mật khẩu</title>

    <style>

        .forgot-page {
            max-width: 450px;
            margin: 50px auto;
        }

        .forgot-card {
            background: #fff;
            border: 1px solid #dee2e6;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,.08);
        }

        .forgot-title {
            text-align: center;
            margin-bottom: 20px;
            font-weight: 600;
        }

        .forgot-description {
            color: #6c757d;
            font-size: 14px;
            text-align: center;
            margin-bottom: 25px;
        }

        .forgot-page .form-label {
            font-weight: 500;
        }

        .forgot-page .form-control {
            border-radius: 8px;
            padding: 10px 12px;
        }

        .forgot-page .form-control:focus {
            border-color: #86b7fe;
            box-shadow: 0 0 0 .2rem rgba(13,110,253,.12);
        }

        .forgot-btn {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
        }

        .forgot-back {
            text-align: center;
            margin-top: 20px;
        }

        .forgot-back a {
            text-decoration: none;
        }

        .forgot-error {
            font-size: 14px;
            margin-top: 5px;
        }

    </style>

</head>

<body>

<div class="forgot-page">

    <div class="forgot-card">

        <h3 class="forgot-title">
            Quên mật khẩu
        </h3>

        <p class="forgot-description">
            Nhập email đã đăng ký để nhận mã OTP.
        </p>

        <% if (request.getAttribute("error") != null) { %>

            <div class="alert alert-danger">
                ${error}
            </div>

        <% } %>

        <form
            action="${pageContext.request.contextPath}/forgot-password"
            method="post"
            onsubmit="return validateForgotPasswordForm();">

            <div class="mb-3">

                <label class="form-label">
                    Email
                </label>

                <input
                    type="email"
                    id="email"
                    name="email"
                    class="form-control"
                    value="${param.email}"
                    placeholder="example@gmail.com">

                <div
                    id="emailError"
                    class="text-danger forgot-error">
                </div>

            </div>

            <button
                type="submit"
                class="btn btn-primary forgot-btn">

                Gửi mã OTP

            </button>

        </form>

        <div class="forgot-back">

            <a href="${pageContext.request.contextPath}/login">
                ← Quay lại đăng nhập
            </a>

        </div>

    </div>

</div>

<script
    src="${pageContext.request.contextPath}/assets/js/validation.js">
</script>

</body>
</html>