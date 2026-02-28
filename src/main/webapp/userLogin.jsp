<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Login - E-Commerce</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body{
            min-height:100vh;
            background: linear-gradient(135deg,#74ebd5,#ACB6E5);
            display:flex;
            justify-content:center;
            align-items:center;
            padding:20px;
        }

        .login-container{
            background: rgba(255,255,255,0.95);
            padding:35px 30px;
            width:100%;
            max-width:380px;
            border-radius:15px;
            box-shadow:0 15px 35px rgba(0,0,0,0.2);
            animation: fadeIn 0.6s ease;
        }

        h2{
            text-align:center;
            margin-bottom:25px;
            color:#333;
            font-size:24px;
        }

        .input-group{
            margin-bottom:18px;
        }

        .input-group label{
            display:block;
            font-size:13px;
            margin-bottom:5px;
            color:#555;
        }

        .input-group input{
            width:100%;
            padding:10px 12px;
            border-radius:8px;
            border:1px solid #ccc;
            font-size:14px;
            transition:0.3s;
        }

        .input-group input:focus{
            border-color:#4e73df;
            outline:none;
            box-shadow:0 0 8px rgba(78,115,223,0.4);
        }

        .btn{
            width:100%;
            padding:11px;
            border:none;
            border-radius:8px;
            background:#4e73df;
            color:white;
            font-size:16px;
            font-weight:bold;
            cursor:pointer;
            transition:all 0.3s ease;
        }

        .btn:hover{
            background:#2e59d9;
            transform:translateY(-3px);
            box-shadow:0 8px 18px rgba(46,89,217,0.4);
        }

        .extra-links{
            text-align:center;
            margin-top:15px;
            font-size:13px;
        }

        .extra-links a{
            text-decoration:none;
            color:#4e73df;
            font-weight:600;
        }

        @keyframes fadeIn{
            from{
                opacity:0;
                transform:translateY(25px);
            }
            to{
                opacity:1;
                transform:translateY(0);
            }
        }

        @media(max-width:480px){
            .login-container{
                padding:25px;
            }
        }
    </style>
</head>

<body>

<div class="login-container">
    <h2>Welcome Back 👋</h2>

    <form action="loginUser" method="post">

        <div class="input-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit" class="btn">Login</button>

        <div class="extra-links">
            Don't have an account? <a href="userRegister.jsp">Register</a>
        </div>

    </form>
</div>

</body>
</html>