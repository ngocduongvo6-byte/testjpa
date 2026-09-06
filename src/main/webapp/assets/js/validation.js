/* ============================================================
 * COMMON FUNCTIONS
 * ============================================================
 */


/*
 * Hiển thị lỗi cho input
 *
 * Ví dụ:
 * showError("password", "Mật khẩu không hợp lệ");
 *
 * Khi đó HTML cần có:
 * <div id="passwordError"></div>
 */
function showError(fieldId, message) {

    const field = document.getElementById(fieldId);

    const error = document.getElementById(
        fieldId + "Error"
    );


    if (field) {

        field.classList.add("is-invalid");

        field.classList.remove("is-valid");
    }


    if (error) {

        error.textContent = message;
    }
}


/*
 * Xóa lỗi của input
 */
function clearError(fieldId) {

    const field = document.getElementById(fieldId);

    const error = document.getElementById(
        fieldId + "Error"
    );


    if (field) {

        field.classList.remove("is-invalid");

    }


    if (error) {

        error.textContent = "";

    }
}


/*
 * Đánh dấu input hợp lệ
 */
function showValid(fieldId) {

    const field = document.getElementById(fieldId);


    if (field) {

        field.classList.remove("is-invalid");

        field.classList.add("is-valid");

    }
}


/*
 * Kiểm tra rỗng
 */
function isEmpty(value) {

    return value === null ||
           value === undefined ||
           value.trim() === "";

}


/*
 * Kiểm tra độ dài
 */
function isLengthValid(value, min, max) {

    if (value === null ||
        value === undefined) {

        return false;

    }


    const length = value.trim().length;


    return length >= min &&
           length <= max;

}


/*
 * Kiểm tra Email
 */
function isValidEmail(email) {

    const regex =
        /^[^\s@]+@[^\s@]+\.[^\s@]+$/;


    return regex.test(email);

}


/*
 * Kiểm tra số điện thoại Việt Nam
 *
 * Ví dụ:
 * 0912345678
 * +84912345678
 */
function isValidPhone(phone) {

    const regex =
        /^(0|\+84)[0-9]{9,10}$/;


    return regex.test(phone);

}


/*
 * Kiểm tra username
 *
 * Chỉ cho phép:
 * - chữ
 * - số
 * - dấu _
 *
 * Độ dài: 4 - 30 ký tự
 */
function isValidUsername(username) {

    const regex =
        /^[a-zA-Z0-9_]{4,30}$/;


    return regex.test(username);

}


/*
 * Kiểm tra password
 *
 * Độ dài: 6 - 100 ký tự
 */
function isValidPassword(password) {

    return password.length >= 6 &&
           password.length <= 100;

}


/*
 * Kiểm tra OTP
 *
 * OTP gồm đúng 6 chữ số
 */
function isValidOtp(otp) {

    const regex =
        /^[0-9]{6}$/;


    return regex.test(otp);

}


/*
 * Kiểm tra giá sản phẩm
 */
function isValidPrice(price) {

    const number = Number(price);


    return !isNaN(number) &&
           number > 0;

}


/*
 * Kiểm tra số lượng
 */
function isValidQuantity(quantity) {

    const number = Number(quantity);


    return Number.isInteger(number) &&
           number >= 0;

}


/*
 * Kiểm tra file ảnh
 *
 * Cho phép:
 * JPG
 * JPEG
 * PNG
 * GIF
 * WEBP
 *
 * Dung lượng tối đa: 5MB
 */
function isValidImage(file) {

    if (!file) {

        return true;

    }


    const fileName =
        file.name.toLowerCase();


    const allowedExtensions = [

        ".jpg",
        ".jpeg",
        ".png",
        ".gif",
        ".webp"

    ];


    const validExtension =
        allowedExtensions.some(
            function(extension) {

                return fileName.endsWith(
                    extension
                );

            }
        );


    if (!validExtension) {

        return false;

    }


    const maxSize =
        5 * 1024 * 1024;


    if (file.size > maxSize) {

        return false;

    }


    return true;

}



/* ============================================================
 * CATEGORY
 * ============================================================
 */

function validateCategoryForm() {

    let valid = true;


    /*
     * Xóa lỗi cũ
     */
    clearError("categoryname");
    clearError("images");


    /*
     * CATEGORY NAME
     */
    const categoryNameElement =
        document.getElementById("categoryname");


    if (categoryNameElement) {

        const categoryName =
            categoryNameElement.value.trim();


        if (isEmpty(categoryName)) {

            showError(
                "categoryname",
                "Tên danh mục không được để trống!"
            );

            valid = false;


        } else if (
            !isLengthValid(
                categoryName,
                2,
                100
            )
        ) {

            showError(
                "categoryname",
                "Tên danh mục phải từ 2 đến 100 ký tự!"
            );

            valid = false;


        } else {

            showValid("categoryname");

        }

    }


    /*
     * IMAGE
     */
    const imageInput =
        document.getElementById("images");


    if (
        imageInput &&
        imageInput.files &&
        imageInput.files.length > 0
    ) {

        const file =
            imageInput.files[0];


        if (!isValidImage(file)) {

            showError(
                "images",
                "Ảnh phải là JPG, JPEG, PNG, GIF hoặc WEBP và không quá 5MB!"
            );

            valid = false;


        } else {

            showValid("images");

        }

    }


    return valid;

}



/* ============================================================
 * REGISTER
 * ============================================================
 */

function validateRegisterForm() {

    let valid = true;


    /*
     * Xóa lỗi cũ
     */
    clearError("username");
    clearError("email");
    clearError("password");
    clearError("confirmPassword");


    /*
     * USERNAME
     */
    const usernameElement =
        document.getElementById("username");


    if (usernameElement) {

        const username =
            usernameElement.value.trim();


        if (isEmpty(username)) {

            showError(
                "username",
                "Tên đăng nhập không được để trống!"
            );

            valid = false;


        } else if (
            !isValidUsername(username)
        ) {

            showError(
                "username",
                "Tên đăng nhập chỉ gồm chữ, số, dấu _ và dài từ 4 đến 30 ký tự!"
            );

            valid = false;


        } else {

            showValid("username");

        }

    }


    /*
     * EMAIL
     */
    const emailElement =
        document.getElementById("email");


    if (emailElement) {

        const email =
            emailElement.value.trim();


        if (isEmpty(email)) {

            showError(
                "email",
                "Email không được để trống!"
            );

            valid = false;


        } else if (
            !isValidEmail(email)
        ) {

            showError(
                "email",
                "Email không hợp lệ!"
            );

            valid = false;


        } else {

            showValid("email");

        }

    }


    /*
     * PASSWORD
     *
     * Cho phép mật khẩu từ 6 đến 100 ký tự.
     *
     * Ví dụ:
     * 123456  -> hợp lệ
     * 12345678 -> hợp lệ
     * abcdefgh -> hợp lệ
     */
    const passwordElement =
        document.getElementById("password");


    let password = "";


    if (passwordElement) {

        password =
            passwordElement.value;


        if (password === "") {

            showError(
                "password",
                "Mật khẩu không được để trống!"
            );

            valid = false;


        } else if (
            !isValidPassword(password)
        ) {

            showError(
                "password",
                "Mật khẩu phải từ 6 đến 100 ký tự!"
            );

            valid = false;


        } else {

            showValid("password");

        }

    }


    /*
     * CONFIRM PASSWORD
     */
    const confirmPasswordElement =
        document.getElementById("confirmPassword");


    if (confirmPasswordElement) {

        const confirmPassword =
            confirmPasswordElement.value;


        if (confirmPassword === "") {

            showError(
                "confirmPassword",
                "Vui lòng nhập lại mật khẩu!"
            );

            valid = false;


        } else if (
            password !== confirmPassword
        ) {

            showError(
                "confirmPassword",
                "Mật khẩu nhập lại không khớp!"
            );

            valid = false;


        } else {

            showValid("confirmPassword");

        }

    }


    return valid;

}



/* ============================================================
 * LOGIN
 * ============================================================
 */

function validateLoginForm() {

    let valid = true;


    /*
     * Xóa lỗi cũ
     */
    clearError("username");
    clearError("password");


    /*
     * USERNAME
     */
    const usernameElement =
        document.getElementById("username");


    if (usernameElement) {

        const username =
            usernameElement.value.trim();


        if (isEmpty(username)) {

            showError(
                "username",
                "Vui lòng nhập tên đăng nhập!"
            );

            valid = false;


        } else {

            showValid("username");

        }

    }


    /*
     * PASSWORD
     */
    const passwordElement =
        document.getElementById("password");


    if (passwordElement) {

        const password =
            passwordElement.value;


        if (password === "") {

            showError(
                "password",
                "Vui lòng nhập mật khẩu!"
            );

            valid = false;


        } else {

            showValid("password");

        }

    }


    return valid;

}



/* ============================================================
 * OTP
 * ============================================================
 */

function validateOtpForm() {

    let valid = true;


    clearError("otp");


    const otpElement =
        document.getElementById("otp");


    if (otpElement) {

        const otp =
            otpElement.value.trim();


        if (isEmpty(otp)) {

            showError(
                "otp",
                "Vui lòng nhập mã OTP!"
            );

            valid = false;


        } else if (
            !isValidOtp(otp)
        ) {

            showError(
                "otp",
                "OTP phải gồm đúng 6 chữ số!"
            );

            valid = false;


        } else {

            showValid("otp");

        }

    }


    return valid;

}



/* ============================================================
 * FORGOT PASSWORD
 * ============================================================
 */

function validateForgotPasswordForm() {

    let valid = true;


    clearError("email");


    const emailElement =
        document.getElementById("email");


    if (emailElement) {

        const email =
            emailElement.value.trim();


        if (isEmpty(email)) {

            showError(
                "email",
                "Email không được để trống!"
            );

            valid = false;


        } else if (
            !isValidEmail(email)
        ) {

            showError(
                "email",
                "Email không hợp lệ!"
            );

            valid = false;


        } else {

            showValid("email");

        }

    }


    return valid;

}



/* ============================================================
 * RESET PASSWORD
 * ============================================================
 */

function validateResetPasswordForm() {

    let valid = true;


    clearError("otp");
    clearError("password");
    clearError("confirmPassword");


    /*
     * OTP
     */
    const otpElement =
        document.getElementById("otp");


    if (otpElement) {

        const otp =
            otpElement.value.trim();


        if (isEmpty(otp)) {

            showError(
                "otp",
                "Vui lòng nhập OTP!"
            );

            valid = false;


        } else if (
            !isValidOtp(otp)
        ) {

            showError(
                "otp",
                "OTP phải gồm đúng 6 chữ số!"
            );

            valid = false;


        } else {

            showValid("otp");

        }

    }


    /*
     * PASSWORD
     */
    const passwordElement =
        document.getElementById("password");


    let password = "";


    if (passwordElement) {

        password =
            passwordElement.value;


        if (password === "") {

            showError(
                "password",
                "Mật khẩu không được để trống!"
            );

            valid = false;


        } else if (
            !isValidPassword(password)
        ) {

            showError(
                "password",
                "Mật khẩu phải từ 6 đến 100 ký tự!"
            );

            valid = false;


        } else {

            showValid("password");

        }

    }


    /*
     * CONFIRM PASSWORD
     */
    const confirmPasswordElement =
        document.getElementById(
            "confirmPassword"
        );


    if (confirmPasswordElement) {

        const confirmPassword =
            confirmPasswordElement.value;


        if (confirmPassword === "") {

            showError(
                "confirmPassword",
                "Vui lòng nhập lại mật khẩu!"
            );

            valid = false;


        } else if (
            password !== confirmPassword
        ) {

            showError(
                "confirmPassword",
                "Mật khẩu nhập lại không khớp!"
            );

            valid = false;


        } else {

            showValid("confirmPassword");

        }

    }


    return valid;

}



/* ============================================================
 * PRODUCT
 * ============================================================
 */

function validateProductForm() {

    let valid = true;


    clearError("productname");
    clearError("description");
    clearError("price");
    clearError("quantity");
    clearError("images");


    /*
     * PRODUCT NAME
     */
    const productNameElement =
        document.getElementById("productname");


    if (productNameElement) {

        const productName =
            productNameElement.value.trim();


        if (isEmpty(productName)) {

            showError(
                "productname",
                "Tên sản phẩm không được để trống!"
            );

            valid = false;


        } else if (
            !isLengthValid(
                productName,
                2,
                150
            )
        ) {

            showError(
                "productname",
                "Tên sản phẩm phải từ 2 đến 150 ký tự!"
            );

            valid = false;


        } else {

            showValid("productname");

        }

    }


    /*
     * DESCRIPTION
     */
    const descriptionElement =
        document.getElementById(
            "description"
        );


    if (descriptionElement) {

        const description =
            descriptionElement.value.trim();


        if (description.length > 5000) {

            showError(
                "description",
                "Mô tả không được vượt quá 5000 ký tự!"
            );

            valid = false;


        } else {

            showValid("description");

        }

    }


    /*
     * PRICE
     */
    const priceElement =
        document.getElementById("price");


    if (priceElement) {

        const price =
            priceElement.value.trim();


        if (isEmpty(price)) {

            showError(
                "price",
                "Giá sản phẩm không được để trống!"
            );

            valid = false;


        } else if (
            !isValidPrice(price)
        ) {

            showError(
                "price",
                "Giá sản phẩm phải lớn hơn 0!"
            );

            valid = false;


        } else {

            showValid("price");

        }

    }


    /*
     * QUANTITY
     */
    const quantityElement =
        document.getElementById("quantity");


    if (quantityElement) {

        const quantity =
            quantityElement.value.trim();


        if (isEmpty(quantity)) {

            showError(
                "quantity",
                "Số lượng không được để trống!"
            );

            valid = false;


        } else if (
            !isValidQuantity(quantity)
        ) {

            showError(
                "quantity",
                "Số lượng phải là số nguyên không âm!"
            );

            valid = false;


        } else {

            showValid("quantity");

        }

    }


    /*
     * IMAGE
     */
    const imageInput =
        document.getElementById("images");


    if (
        imageInput &&
        imageInput.files &&
        imageInput.files.length > 0
    ) {

        const file =
            imageInput.files[0];


        if (!isValidImage(file)) {

            showError(
                "images",
                "Ảnh phải là JPG, JPEG, PNG, GIF hoặc WEBP và không quá 5MB!"
            );

            valid = false;


        } else {

            showValid("images");

        }

    }


    return valid;

}



/* ============================================================
 * PROFILE
 * ============================================================
 */

function validateProfileForm() {

    let valid = true;


    clearError("fullname");
    clearError("phone");
    clearError("images");


    /*
     * FULLNAME
     */
    const fullnameElement =
        document.getElementById("fullname");


    if (fullnameElement) {

        const fullname =
            fullnameElement.value.trim();


        if (isEmpty(fullname)) {

            showError(
                "fullname",
                "Họ tên không được để trống!"
            );

            valid = false;


        } else if (
            !isLengthValid(
                fullname,
                2,
                100
            )
        ) {

            showError(
                "fullname",
                "Họ tên phải từ 2 đến 100 ký tự!"
            );

            valid = false;


        } else {

            showValid("fullname");

        }

    }


    /*
     * PHONE
     *
     * Trong server ProfileController
     * phone là bắt buộc.
     */
    const phoneElement =
        document.getElementById("phone");


    if (phoneElement) {

        const phone =
            phoneElement.value.trim();


        if (isEmpty(phone)) {

            showError(
                "phone",
                "Số điện thoại không được để trống!"
            );

            valid = false;


        } else if (
            !isValidPhone(phone)
        ) {

            showError(
                "phone",
                "Số điện thoại không hợp lệ!"
            );

            valid = false;


        } else {

            showValid("phone");

        }

    }


    /*
     * IMAGE
     */
    const imageInput =
        document.getElementById("images");


    if (
        imageInput &&
        imageInput.files &&
        imageInput.files.length > 0
    ) {

        const file =
            imageInput.files[0];


        if (!isValidImage(file)) {

            showError(
                "images",
                "Ảnh phải là JPG, JPEG, PNG, GIF hoặc WEBP và không quá 5MB!"
            );

            valid = false;


        } else {

            showValid("images");

        }

    }


    return valid;

}