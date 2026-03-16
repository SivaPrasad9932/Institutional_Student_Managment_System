<!DOCTYPE html>
<html>
<head>
    <title>Student Registration</title>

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

        .card-reg{
            width:460px;
            border-radius:18px;
            overflow:hidden;
            box-shadow:0 15px 40px rgba(0,0,0,.4);
            animation:fadeIn .6s ease;
        }

        .reg-header{
            background:linear-gradient(135deg,#11998e,#38ef7d);
            color:#fff;
            text-align:center;
            padding:22px;
        }

        .input-icon{
            position:relative;
        }

        .input-icon i{
            position:absolute;
            left:12px;
            top:10px;
            color:#777;
        }

        .form-control{
            border-radius:10px;
            padding-left:38px;
        }

        .btn-reg{
            border:none;
            border-radius:10px;
            font-weight:600;
            background:linear-gradient(135deg,#11998e,#38ef7d);
            transition:.3s;
        }

        .btn-reg:hover{
            transform:translateY(-1px);
            box-shadow:0 6px 15px rgba(0,0,0,.25);
        }

        .footer-text{
            text-align:center;
            margin-top:12px;
        }

        @keyframes fadeIn{
            from{opacity:0;transform:translateY(20px)}
            to{opacity:1;transform:translateY(0)}
        }
    </style>
</head>
<body>

<div class="card card-reg">

    <div class="reg-header">
        <i class="bi bi-person-plus-fill fs-3"></i>
        <h5 class="mb-0 mt-1">Student Registration</h5>
    </div>

    <div class="card-body p-4">

        <form action="user" method="post">

            <div class="mb-3 input-icon">
                <i class="bi bi-person"></i>
                <input name="name" class="form-control" placeholder="Full Name" required>
            </div>

            <div class="mb-3 input-icon">
                <i class="bi bi-lock"></i>
                <input type="password" name="password" class="form-control" placeholder="Password" required>
            </div>

            <div class="mb-3 input-icon">
                <i class="bi bi-geo-alt"></i>
                <input name="address" class="form-control" placeholder="Address">
            </div>

            <div class="mb-3 input-icon">
                <i class="bi bi-envelope"></i>
                <input type="email" name="email" class="form-control" placeholder="Email">
            </div>

            <div class="mb-3 input-icon">
                <i class="bi bi-calendar"></i>
                <input type="date" name="dob" class="form-control">
            </div>

            <div class="mb-3 input-icon">
                <i class="bi bi-mortarboard"></i>
                <input name="course" class="form-control" placeholder="Course">
            </div>

            <div class="mb-3 input-icon">
                <i class="bi bi-telephone"></i>
                <input name="phone" class="form-control" placeholder="Phone">
            </div>

            <button class="btn btn-reg w-100">
                <i class="bi bi-check-circle"></i> Register
            </button>

        </form>

        <div class="footer-text">
            Already have account? 
            <a href="Login.jsp"><strong>Login</strong></a>
        </div>

    </div>
</div>

</body>
</html>