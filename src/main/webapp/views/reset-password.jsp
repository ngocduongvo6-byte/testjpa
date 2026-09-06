<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <title>Đặt lại mật khẩu</title>

    <style>

        .reset-page {
            max-width: 450px;
            margin: 50px auto;
        }

        .reset-card {
            background: #fff;
            border: 1px solid #dee2e6;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,.08);
        }

        .reset-title {
            text-align: center;
            font-weight: 600;
            margin-bottom: 25px;
        }

        .reset-page .form-label {
            font-weight: 500;
        }

        .reset-page .form-control {
            border-radius: 8px;
            padding: 10px 12px;
        }

        .reset-page .form-control:focus {
            border-color: #86b7fe;
            box-shadow: 0 0 0 .2rem rgba(13,110,253,.12);
        }

        .reset-btn {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            margin-top: 5px;
        }

        .reset-error {
            font-size: 14px;
            margin-top: 5px;
        }

    </style>

</head>

<body>

<div class="reset-page">

    <div class="reset-card">

        <h3 class="reset-title">
            Đặt lại mật khẩu
        </h3>

        <% if (request.getAttribute("error") != null) { %>

            <div class="alert alert-danger">
                ${error}
            </div>

        <% } %>

        <form
            action="${pageContext.request.contextPath}/reset-password"
            method="post"
            onsubmit="return validateResetPasswordForm();">

            <div class="mb-3">

                <label class="form-label">
                    Mật khẩu mới
                </label>

                <input
                    type="password"
                    id="password"
                    name="password"
                    class="form-control"
                    placeholder="Nhập mật khẩu mới">

                <div
                    id="passwordError"
                    class="text-danger reset-error">
                </div>

            </div>

            <div class="mb-3">

                <label class="form-label">
                    Nhập lại mật khẩu
                </label>

                <input
                    type="password"
                    id="confirmPassword"
                    name="confirmPassword"
                    class="form-control"
                    placeholder="Nhập lại mật khẩu">

                <div
                    id="confirmPasswordError"
                    class="text-danger reset-error">
                </div>

            </div>

            <button
                type="submit"
                class="btn btn-primary reset-btn">

                Đổi mật khẩu

            </button>

        </form>

    </div>

</div>

<script
    src="${pageContext.request.contextPath}/assets/js/validation.js">
</script>

</body>
</html>