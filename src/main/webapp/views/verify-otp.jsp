<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <title>Xác nhận tài khoản</title>

    <style>

        /* =========================
           VERIFY OTP PAGE
           ========================= */

        .verify-page {
            max-width: 450px;
            margin: 55px auto 70px auto;
            padding: 0 15px;
        }

        .verify-card {
            background: #ffffff;
            border: 1px solid #dee2e6;
            border-radius: 14px;
            padding: 35px;
            text-align: center;
            box-shadow: 0 5px 18px rgba(0, 0, 0, 0.08);
        }

        .verify-icon {
            width: 64px;
            height: 64px;
            margin: 0 auto 18px auto;

            display: flex;
            align-items: center;
            justify-content: center;

            border-radius: 50%;

            background: #e7f1ff;
            color: #0d6efd;

            font-size: 28px;
            font-weight: 600;
        }

        .verify-title {
            font-size: 27px;
            font-weight: 600;
            color: #212529;
            margin-bottom: 10px;
        }

        .verify-description {
            color: #6c757d;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        .verify-page .form-label {
            display: block;
            text-align: left;
            font-weight: 500;
            color: #343a40;
            margin-bottom: 8px;
        }

        .verify-otp-input {
            width: 100%;
            min-height: 52px;

            text-align: center;

            font-size: 25px;
            font-weight: 600;

            letter-spacing: 8px;

            border: 1px solid #ced4da;
            border-radius: 8px;

            padding: 8px 12px;

            transition: all 0.2s ease;
        }

        .verify-otp-input:focus {
            outline: none;
            border-color: #86b7fe;
            box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.12);
        }

        .verify-otp-input::placeholder {
            color: #adb5bd;
            letter-spacing: 5px;
        }

        .verify-error {
            min-height: 22px;
            margin-top: 5px;

            text-align: left;

            font-size: 13px;
        }

        .verify-button {
            width: 100%;
            min-height: 45px;

            margin-top: 8px;

            border-radius: 8px;

            font-size: 16px;
            font-weight: 500;
        }

        .verify-note {
            margin-top: 18px;

            color: #6c757d;

            font-size: 13px;
            line-height: 1.5;
        }

        .verify-back {
            margin-top: 20px;
        }

        .verify-back a {
            color: #0d6efd;
            text-decoration: none;
            font-size: 14px;
        }

        .verify-back a:hover {
            text-decoration: underline;
        }

        .verify-alert {
            text-align: left;
            border-radius: 8px;
            font-size: 14px;
        }

        /* Mobile */

        @media (max-width: 576px) {

            .verify-page {
                margin-top: 30px;
                padding: 0 10px;
            }

            .verify-card {
                padding: 25px 20px;
            }

            .verify-title {
                font-size: 24px;
            }

            .verify-otp-input {
                font-size: 22px;
                letter-spacing: 6px;
            }
        }

    </style>

</head>

<body>

<div class="verify-page">

    <div class="verify-card">


        <!-- =========================
             ICON
             ========================= -->

        <div class="verify-icon">

            ✓

        </div>


        <!-- =========================
             TITLE
             ========================= -->

        <h2 class="verify-title">

            Xác nhận tài khoản

        </h2>


        <p class="verify-description">

            Mã OTP đã được gửi đến email của bạn.
            <br>

            Vui lòng nhập mã OTP gồm
            <strong>6 chữ số</strong>
            để kích hoạt tài khoản.

        </p>


        <!-- =========================
             SERVER ERROR
             ========================= -->

        <% if (request.getAttribute("error") != null) { %>

            <div class="alert alert-danger verify-alert">

                ${error}

            </div>

        <% } %>


        <!-- =========================
             VERIFY FORM
             ========================= -->

        <form
            action="${pageContext.request.contextPath}/verify-otp"
            method="post"
            onsubmit="return validateOtpForm();">


            <div class="mb-3">

                <label
                    for="otp"
                    class="form-label">

                    Mã OTP

                </label>


                <input
                    type="text"
                    id="otp"
                    name="otp"
                    class="verify-otp-input"
                    maxlength="6"
                    minlength="6"
                    inputmode="numeric"
                    autocomplete="one-time-code"
                    placeholder="000000">


                <div
                    id="otpError"
                    class="text-danger verify-error">
                </div>

            </div>


            <!-- =========================
                 SUBMIT
                 ========================= -->

            <button
                type="submit"
                class="btn btn-primary verify-button">

                Xác nhận OTP

            </button>

        </form>


        <!-- =========================
             NOTE
             ========================= -->

        <div class="verify-note">

            Mã OTP có hiệu lực trong
            <strong>5 phút</strong>.

            <br>

            Không chia sẻ mã OTP cho người khác.

        </div>


        <!-- =========================
             BACK LOGIN
             ========================= -->

        <div class="verify-back">

            <a
                href="${pageContext.request.contextPath}/login">

                ← Quay lại đăng nhập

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