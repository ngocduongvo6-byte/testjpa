<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="vi">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        <sitemesh:write property="title"/>
    </title>

    <!-- ================= SITE MESH HEAD ================= -->
    <sitemesh:write property="head"/>

    <!-- ================= BOOTSTRAP ================= -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <!-- ================= CSS CHUNG ================= -->
    <link
        rel="stylesheet"
        href="${pageContext.request.contextPath}/assets/css/style.css">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background-color: #f5f6fa;
        }

        .main-content {
            min-height: calc(100vh - 130px);
            padding: 25px 0;
        }

        .site-footer {
            margin-top: 30px;
        }

    </style>

</head>

<body>

    <!-- ================================================= -->
    <!-- NAVBAR -->
    <!-- ================================================= -->

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">

        <div class="container">

            <!-- LOGO -->
            <a class="navbar-brand fw-bold"
               href="${pageContext.request.contextPath}/home">
                BAI DU
            </a>


            <!-- MOBILE BUTTON -->
            <button class="navbar-toggler"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#mainNavbar"
                    aria-controls="mainNavbar"
                    aria-expanded="false"
                    aria-label="Toggle navigation">

                <span class="navbar-toggler-icon"></span>

            </button>


            <!-- MENU -->
            <div class="collapse navbar-collapse"
                 id="mainNavbar">


                <!-- MENU BÊN TRÁI -->

                <ul class="navbar-nav me-auto">


                    <!-- TRANG CHỦ -->

                    <li class="nav-item">

                        <a class="nav-link"
                           href="${pageContext.request.contextPath}/home">

                            Trang chủ

                        </a>

                    </li>


                    <!-- SẢN PHẨM -->

                    <li class="nav-item">

                        <a class="nav-link"
                           href="${pageContext.request.contextPath}/product">

                            Sản phẩm

                        </a>

                    </li>


                    <!-- DANH MỤC -->

                    <li class="nav-item">

                        <a class="nav-link"
                           href="${pageContext.request.contextPath}/admin/categories">

                            Danh mục

                        </a>

                    </li>


                    <!-- QUẢN LÝ SẢN PHẨM -->

                    <li class="nav-item">

                        <a class="nav-link"
                           href="${pageContext.request.contextPath}/admin/products">

                            Quản lý sản phẩm

                        </a>

                    </li>

                </ul>


                <!-- MENU BÊN PHẢI -->

                <ul class="navbar-nav">


                    <!-- PROFILE -->

                    <li class="nav-item">

                        <a class="nav-link"
                           href="${pageContext.request.contextPath}/profile">

                            Hồ sơ

                        </a>

                    </li>


                    <!-- LOGIN -->

                    <li class="nav-item">

                        <a class="nav-link"
                           href="${pageContext.request.contextPath}/login">

                            Đăng nhập

                        </a>

                    </li>

                </ul>

            </div>

        </div>

    </nav>


    <!-- ================================================= -->
    <!-- MAIN CONTENT -->
    <!-- ================================================= -->

    <main class="main-content">

        <div class="container">

            <!--
                SiteMesh lấy phần BODY
                của JSP hiện tại và đưa vào đây.
            -->

            <sitemesh:write property="body"/>

        </div>

    </main>


    <!-- ================================================= -->
    <!-- FOOTER -->
    <!-- ================================================= -->

    <footer class="site-footer bg-dark text-white">

        <div class="container py-4 text-center">

            <p class="mb-1">
                Bài tập Servlet / JPA
            </p>

            <small>
                © 2026 - BAI DU
            </small>

        </div>

    </footer>


    <!-- ================================================= -->
    <!-- BOOTSTRAP JS -->
    <!-- ================================================= -->

    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
    </script>

</body>

</html>