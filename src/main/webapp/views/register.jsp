<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <title>Đăng ký tài khoản</title>

    <style>

        /* =========================
           REGISTER PAGE
           ========================= */

        .register-page {
            max-width: 520px;
            margin: 40px auto 60px auto;
            padding: 0 15px;
        }

        .register-card {
            background: #ffffff;
            border: 1px solid #dee2e6;
            border-radius: 14px;
            padding: 32px;
            box-shadow: 0 5px 18px rgba(0, 0, 0, 0.08);
        }

        .register-title {
            text-align: center;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #212529;
        }

        .register-subtitle {
            text-align: center;
            color: #6c757d;
            font-size: 14px;
            margin-bottom: 28px;
        }

        .register-page .form-label {
            font-weight: 500;
            color: #343a40;
            margin-bottom: 7px;
        }

        .register-page .form-control {
            min-height: 44px;
            border-radius: 8px;
            padding: 9px 12px;
            border: 1px solid #ced4da;
            transition: all 0.2s ease;
        }

        .register-page .form-control:focus {
            border-color: #86b7fe;
            box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.12);
        }

        .register-page .form-control::placeholder {
            color: #adb5bd;
        }

        .register-error {
            min-height: 20px;
            margin-top: 4px;
            font-size: 13px;
        }

        .register-button {
            width: 100%;
            min-height: 45px;
            margin-top: 8px;
            border-radius: 8px;
            font-weight: 500;
            font-size: 16px;
        }

        .register-login {
            text-align: center;
            margin-top: 22px;
            color: #6c757d;
            font-size: 14px;
        }

        .register-login a {
            text-decoration: none;
            font-weight: 500;
        }

        .register-login a:hover {
            text-decoration: underline;
        }

        .register-alert {
            border-radius: 8px;
            font-size: 14px;
        }

        /* Password note */

        .password-note {
            font-size: 12px;
            color: #6c757d;
            margin-top: 4px;
        }

        /* Mobile */

        @media (max-width: 576px) {

            .register-page {
                margin-top: 25px;
                padding: 0 10px;
            }

            .register-card {
                padding: 22px;
            }

            .register-title {
                font-size: 24px;
            }
        }

    </style>

</head>

<body>

<div class="register-page">

    <div class="register-card">

        <!-- =========================
             TITLE
             ========================= -->

        <h2 class="register-title">
            Đăng ký tài khoản
        </h2>

        <p class="register-subtitle">
            Tạo tài khoản mới để sử dụng hệ thống
        </p>


        <!-- =========================
             SERVER ERROR
             ========================= -->

        <% if (request.getAttribute("error") != null) { %>

            <div class="alert alert-danger register-alert">

                ${error}

            </div>

        <% } %>


        <!-- =========================
             REGISTER FORM
             ========================= -->

        <form
            action="${pageContext.request.contextPath}/register"
            method="post"
            onsubmit="return validateRegisterForm();">


            <!-- USERNAME -->

            <div class="mb-3">

                <label
                    for="username"
                    class="form-label">

                    Tên đăng nhập

                </label>

                <input
                    type="text"
                    id="username"
                    name="username"
                    class="form-control"
                    value="${param.username}"
                    placeholder="Nhập tên đăng nhập"
                    maxlength="50"
                    autocomplete="username">

                <div
                    id="usernameError"
                    class="text-danger register-error">
                </div>

            </div>


            <!-- EMAIL -->

            <div class="mb-3">

                <label
                    for="email"
                    class="form-label">

                    Email

                </label>

                <input
                    type="email"
                    id="email"
                    name="email"
                    class="form-control"
                    value="${param.email}"
                    placeholder="example@gmail.com"
                    maxlength="100"
                    autocomplete="email">

                <div
                    id="emailError"
                    class="text-danger register-error">
                </div>

            </div>


            <!-- PASSWORD -->

            <div class="mb-3">

                <label
                    for="password"
                    class="form-label">

                    Mật khẩu

                </label>

                <input
                    type="password"
                    id="password"
                    name="password"
                    class="form-control"
                    placeholder="Nhập mật khẩu"
                    autocomplete="new-password">

                <div
                    id="passwordError"
                    class="text-danger register-error">
                </div>

                <div class="password-note">
                    Mật khẩu phải có ít nhất 6 ký tự.
                </div>

            </div>


            <!-- CONFIRM PASSWORD -->

            <div class="mb-3">

                <label
                    for="confirmPassword"
                    class="form-label">

                    Xác nhận mật khẩu

                </label>

                <input
                    type="password"
                    id="confirmPassword"
                    name="confirmPassword"
                    class="form-control"
                    placeholder="Nhập lại mật khẩu"
                    autocomplete="new-password">

                <div
                    id="confirmPasswordError"
                    class="text-danger register-error">
                </div>

            </div>


            <!-- SUBMIT -->

            <button
                type="submit"
                class="btn btn-primary register-button">

                Đăng ký

            </button>

        </form>


        <!-- =========================
             LOGIN LINK
             ========================= -->

        <div class="register-login">

            Đã có tài khoản?

            <a
                href="${pageContext.request.contextPath}/login">

                Đăng nhập

            </a>

        </div>

    </div>

</div>


<!-- =========================
     VALIDATION JS
     ========================= -->

<script
    src="${pageContext.request.contextPath}/assets/js/validation.js">
</script>

</body>
</html>