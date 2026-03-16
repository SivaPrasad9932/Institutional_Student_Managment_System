<!DOCTYPE html>
<html>
<head>
    <title>Student Login</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #1d4350, #a43931);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-card {
            width: 420px;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 15px 40px rgba(0,0,0,0.4);
            animation: fadeIn 0.6s ease-in-out;
        }

        .login-header {
            background: linear-gradient(135deg, #36d1dc, #5b86e5);
            color: white;
            text-align: center;
            padding: 25px;
        }

        .login-header i {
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

        .btn-login {
            border-radius: 10px;
            background: linear-gradient(135deg, #36d1dc, #5b86e5);
            border: none;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-login:hover {
            transform: translateY(-1px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            opacity: 0.95;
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

<div class="card login-card">

    <!-- Header -->
    <div class="login-header">
        <i class="bi bi-mortarboard-fill"></i>
        <h4 class="mt-2 mb-0">Student Login</h4>
        <small>Access your student portal</small>
    </div>

    <!-- Body -->
    <div class="card-body p-4">

        <form action="Loginuser" method="post">

            <!-- Username -->
            <div class="mb-3 input-icon">
                <i class="bi bi-person"></i>
                <input type="text" name="username"
                       class="form-control"
                       placeholder="Student Username"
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
            <button type="submit" class="btn btn-login w-100">
                <i class="bi bi-box-arrow-in-right"></i>
                Login
            </button>

        </form>

        <!-- Footer -->
        <div class="footer-text">
            <span>
                <i class="bi bi-shield-lock"></i>
                Admin Login?
                <a href="AdminLogin.jsp">Login Here</a>
            </span>
            <br>
            <span>
                <i class="bi bi-person-plus"></i>
                Don’t have an account?
                <a href="Register.jsp">Register</a>
            </span>
        </div>

    </div>

</div>

</body>
</html>