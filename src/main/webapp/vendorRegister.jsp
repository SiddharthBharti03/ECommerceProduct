<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Vendor Registration</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Segoe UI',sans-serif;
        }

        body{
            background: linear-gradient(135deg,#667eea,#764ba2);
            display:flex;
            justify-content:center;
            align-items:center;
            min-height:100vh;
            padding:20px;
        }

        .container{
            background:rgba(255,255,255,0.95);
            backdrop-filter:blur(10px);
            padding:25px 30px;
            width:100%;
            max-width:500px;
            max-height:90vh;
            overflow-y:auto;
            border-radius:15px;
            box-shadow:0 15px 35px rgba(0,0,0,0.25);
        }

        .container::-webkit-scrollbar{
            width:6px;
        }

        .container::-webkit-scrollbar-thumb{
            background:#667eea;
            border-radius:10px;
        }

        h2{
            text-align:center;
            margin-bottom:15px;
            color:#333;
            font-size:22px;
        }

        .form-group{
            margin-bottom:12px;
        }

        label{
            display:block;
            margin-bottom:4px;
            font-size:13px;
            font-weight:600;
            color:#555;
        }

        input{
            width:100%;
            padding:8px 10px;
            border-radius:6px;
            border:1px solid #ccc;
            font-size:13px;
            transition:all 0.3s ease;
        }

        input:focus{
            border-color:#764ba2;
            outline:none;
            box-shadow:0 0 6px rgba(118,75,162,0.4);
        }

        .btn{
            width:100%;
            padding:10px;
            border:none;
            border-radius:8px;
            background:linear-gradient(135deg,#667eea,#764ba2);
            color:white;
            font-size:14px;
            font-weight:600;
            cursor:pointer;
            transition:all 0.3s ease;
            margin-top:10px;
        }

        .btn:hover{
            transform:translateY(-2px);
            box-shadow:0 8px 20px rgba(0,0,0,0.2);
        }

        .error{
            background:#ffe6e6;
            color:red;
            padding:6px;
            border-radius:6px;
            font-size:12px;
            text-align:center;
            margin-bottom:10px;
        }

        .login-link{
            text-align:center;
            margin-top:12px;
            font-size:13px;
        }

        .login-link a{
            color:#667eea;
            text-decoration:none;
            font-weight:600;
        }

        .login-link a:hover{
            text-decoration:underline;
        }

        @media(max-width:480px){
            .container{
                padding:20px;
            }
        }

    </style>
</head>

<body>

<div class="container">
    <h2>Vendor Registration</h2>

    <% if(request.getAttribute("error") != null){ %>
        <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>

    <form action="registerVendor" method="post">

        <div class="form-group">
            <label>Business Name</label>
            <input type="text" name="businessName" required>
        </div>

        <div class="form-group">
            <label>Owner Name</label>
            <input type="text" name="ownerName" required>
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <div class="form-group">
            <label>Phone</label>
            <input type="text" name="phone" required>
        </div>

        <div class="form-group">
            <label>GST Number</label>
            <input type="text" name="gstNumber" required>
        </div>

        <div class="form-group">
            <label>Business Address</label>
            <input type="text" name="businessAddress" required>
        </div>

        <div class="form-group">
            <label>City</label>
            <input type="text" name="city" required>
        </div>

        <div class="form-group">
            <label>State</label>
            <input type="text" name="state" required>
        </div>

        <div class="form-group">
            <label>Pincode</label>
            <input type="text" name="pincode" required>
        </div>

        <button type="submit" class="btn">Register Vendor</button>
    </form>

    <div class="login-link">
        Already have an account? <a href="vendorLogin.jsp">Login</a>
    </div>
</div>

</body>
</html>