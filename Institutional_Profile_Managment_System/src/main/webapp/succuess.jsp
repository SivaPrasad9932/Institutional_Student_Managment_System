
<!DOCTYPE html>
<html>
<head>
    <title>Registration Success</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <style>
        body{
            background: linear-gradient(135deg,#0f2027,#203a43,#2c5364);
            height:100vh;
            display:flex;
            align-items:center;
            justify-content:center;
        }

        .success-card{
            width:420px;
            border-radius:18px;
            overflow:hidden;
            box-shadow:0 15px 40px rgba(0,0,0,.4);
            animation:fadeIn .6s ease;
            text-align:center;
        }

        .success-header{
            background:linear-gradient(135deg,#11998e,#38ef7d);
            color:#fff;
            padding:30px 20px;
        }

        .success-header i{
            font-size:48px;
        }

        .btn-login{
            border:none;
            border-radius:10px;
            font-weight:600;
            background:linear-gradient(135deg,#36d1dc,#5b86e5);
            transition:.3s;
        }

        .btn-login:hover{
            transform:translateY(-1px);
            box-shadow:0 6px 15px rgba(0,0,0,.25);
        }

        @keyframes fadeIn{
            from{opacity:0;transform:translateY(20px)}
            to{opacity:1;transform:translateY(0)}
        }
    </style>
</head>
<body>

<div class="card success-card">

    <div class="success-header">
        <i class="bi bi-check-circle-fill"></i>
        <h4 class="mt-2 mb-0">Registration Successful</h4>
        <small>Your account has been created</small>
    </div>

    <div class="card-body p-4">

        <p class="text-muted mb-4">
            You can now login using your credentials.
        </p>

        <a href="Login.jsp" class="btn btn-login w-100">
            <i class="bi bi-box-arrow-in-right"></i>
            Go to Login
        </a>

    </div>

</div>

</body>
</html>
        </div>
    </div>
</div>

</body>
</html>
