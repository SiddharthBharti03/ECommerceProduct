<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Vendor Login</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Segoe UI',sans-serif;
        }

        body{
            background: linear-gradient(135deg,#1d2671,#c33764);
            display:flex;
            justify-content:center;
            align-items:center;
            height:100vh;
        }

        .login-container{
            background:white;
            padding:35px 40px;
            width:380px;
            border-radius:12px;
            box-shadow:0 10px 25px rgba(0,0,0,0.25);
        }

        h2{
            text-align:center;
            margin-bottom:25px;
            color:#333;
        }

        .form-group{
            margin-bottom:18px;
        }

        label{
            display:block;
            margin-bottom:6px;
            font-size:14px;
            font-weight:500;
            color:#555;
        }

        input{
            width:100%;
            padding:10px;
            border-radius:6px;
            border:1px solid #ccc;
            font-size:14px;
            transition:0.3s ease;
        }

        input:focus{
            border-color:#c33764;
            outline:none;
            box-shadow:0 0 6px rgba(195,55,100,0.4);
        }

        .btn{
            width:100%;
            padding:12px;
            border:none;
            border-radius:6px;
            background:#c33764;
            color:white;
            font-size:15px;
            font-weight:600;
            cursor:pointer;
            transition:0.3s ease;
        }

        .btn:hover{
            background:#a82d55;
            transform:scale(1.04);
        }

        .error{
            background:#ffe5e5;
            color:red;
            padding:8px;
            border-radius:6px;
            font-size:13px;
            margin-bottom:12px;
            text-align:center;
        }

        .success{
            background:#e6ffed;
            color:green;
            padding:8px;
            border-radius:6px;
            font-size:13px;
            margin-bottom:12px;
            text-align:center;
        }

        .register-link{
            text-align:center;
            margin-top:15px;
            font-size:14px;
        }

        .register-link a{
            color:#c33764;
            text-decoration:none;
            font-weight:500;
        }

        .register-link a:hover{
            text-decoration:underline;
        }

    </style>
</head>

<body>

<div class="login-container">

    <h2>Vendor Login</h2>

    <% if(request.getAttribute("error") != null){ %>
        <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>

    <% if(request.getParameter("msg") != null){ %>
        <div class="success"><%= request.getParameter("msg") %></div>
    <% } %>

    <form action="vendorLogin" method="post">

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit" class="btn">Login</button>

    </form>

    <div class="register-link">
        Don’t have an account? <a href="vendorRegister.jsp">Register Here</a>
    </div>

</div>

</body>
</html>