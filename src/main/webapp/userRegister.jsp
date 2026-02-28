<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>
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
            background: linear-gradient(120deg,#89f7fe,#66a6ff);
            display:flex;
            justify-content:center;
            align-items:center;
            padding:20px;
        }

        .container{
            background:white;
            padding:25px 30px;
            width:100%;
            max-width:420px;
            border-radius:12px;
            box-shadow:0 10px 25px rgba(0,0,0,0.15);
            animation: fadeIn 0.6s ease;
        }

        h2{
            text-align:center;
            margin-bottom:18px;
            color:#333;
            font-size:22px;
        }

        .row{
            display:flex;
            gap:10px;
        }

        .input-group{
            margin-bottom:10px;
            width:100%;
        }

        .input-group label{
            font-size:12px;
            color:#555;
            margin-bottom:4px;
            display:block;
        }

        .input-group input{
            width:100%;
            padding:8px 10px;
            border-radius:6px;
            border:1px solid #ccc;
            font-size:13px;
            transition:0.3s;
        }

        .input-group input:focus{
            border-color:#66a6ff;
            outline:none;
            box-shadow:0 0 6px rgba(102,166,255,0.4);
        }

        .btn{
            width:100%;
            padding:10px;
            margin-top:8px;
            border:none;
            border-radius:6px;
            background:#66a6ff;
            color:white;
            font-size:15px;
            font-weight:bold;
            cursor:pointer;
            transition: all 0.3s ease;
        }

        .btn:hover{
            background:#4e8df5;
            transform: translateY(-3px);
            box-shadow:0 8px 18px rgba(78,141,245,0.4);
        }

        .login-link{
            text-align:center;
            margin-top:10px;
            font-size:13px;
        }

        .login-link a{
            text-decoration:none;
            color:#4e8df5;
            font-weight:600;
        }

        @keyframes fadeIn{
            from{
                opacity:0;
                transform:translateY(20px);
            }
            to{
                opacity:1;
                transform:translateY(0);
            }
        }

        @media(max-width:480px){
            .row{
                flex-direction:column;
            }
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Create Account</h2>

    <form action="registerUser" method="post">

        <div class="input-group">
            <label>Full Name</label>
            <input type="text" name="fullName" required>
        </div>

        <div class="row">
            <div class="input-group">
                <label>Email</label>
                <input type="email" name="email" required>
            </div>

            <div class="input-group">
                <label>Phone</label>
                <input type="text" name="phone" required>
            </div>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" minLength=8 maxLength=15 required>
        </div>

        <div class="row">
            <div class="input-group">
                <label>City</label>
                <input type="text" name="city">
            </div>

            <div class="input-group">
                <label>State</label>
                <input type="text" name="state">
            </div>
        </div>

        <div class="row">
            <div class="input-group">
                <label>Pincode</label>
                <input type="text" name="pincode" minLength=5 maxLength=9>
            </div>

            <div class="input-group">
                <label>Address</label>
                <input type="text" name="address">
            </div>
        </div>

        <input type="hidden" name="role" value="USER">

        <button type="submit" class="btn">Register</button>

        <div class="login-link">
            Already have an account? <a href="userLogin.jsp">Login</a>
        </div>

    </form>
</div>

</body>
</html>