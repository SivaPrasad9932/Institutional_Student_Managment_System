<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #141e30, #243b55);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .admin-card {
            width: 420px;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 15px 40px rgba(0,0,0,0.4);
            animation: fadeIn 0.6s ease-in-out;
        }

        .admin-header {
            background: linear-gradient(135deg, #ff512f, #dd2476);
            color: white;
            text-align: center;
            padding: 25px;
        }

        .admin-header i {
            font-size: 40px;
        }

        .form-control {
            border-radius: 10px;
            padding-left: 40px;
        }

        .input-icon {
            position: relative;
        }

        .input-icon i {
            position: absolute;
            left: 12px;
            top: 10px;
            color: #888;
        }

        .btn-admin {
            border-radius: 10px;
            background: linear-gradient(135deg, #ff512f, #dd2476);
            border: none;
            font-weight: 600;
        }

        .btn-admin:hover {
            opacity: 0.9;
        }

        .footer-text {
            text-align: center;
            margin-top: 15px;
        }

        .footer-text a {
            text-decoration: none;
            font-weight: 600;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>
<body>

<div class="card admin-card">

    <!-- Header -->
    <div class="admin-header">
        <i class="bi bi-shield-lock-fill"></i>
        <h4 class="mt-2 mb-0">Admin Login</h4>
        <small>Secure Administration Panel</small>
    </div>

    <!-- Body -->
    <div class="card-body p-4">

        <form action="AdminLoginServlet" method="post">

            <!-- Username -->
            <div class="mb-3 input-icon">
                <i class="bi bi-person"></i>
                <input type="text" name="username"
                       class="form-control"
                       placeholder="Admin Username"
                       required>
            </div>

            <!-- Password -->
            <div class="mb-3 input-icon">
                <i class="bi bi-lock"></i>
                <input type="password" name="password"
                       class="form-control"
                       placeholder="Password"
                       required>
            </div>

            <!-- Button -->
            <button type="submit" class="btn btn-admin w-100">
                <i class="bi bi-box-arrow-in-right"></i>
                Login as Admin
            </button>

        </form>

        <!-- Footer -->
        <div class="footer-text">
            <span>
                <i class="bi bi-mortarboard"></i>
                Student Login?
                <a href="Login.jsp">Login Here</a>
            </span>
        </div>

    </div>

</div>

</body>
</html>