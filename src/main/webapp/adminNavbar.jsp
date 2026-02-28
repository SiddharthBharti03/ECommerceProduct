<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Navbar</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family: 'Poppins', sans-serif;
        }

        body{
            background-color:#f4f6f9;
        }

        .navbar{
            display:flex;
            justify-content:space-between;
            align-items:center;
            padding:15px 40px;
            background:linear-gradient(135deg,#1e3c72,#2a5298);
            box-shadow:0 4px 10px rgba(0,0,0,0.2);
        }

        .nav-left a{
            text-decoration:none;
            color:white;
            margin-right:25px;
            font-weight:500;
            position:relative;
            transition:0.3s;
        }

        .nav-left a::after{
            content:"";
            position:absolute;
            left:0;
            bottom:-5px;
            width:0%;
            height:2px;
            background:white;
            transition:0.3s;
        }

        .nav-left a:hover::after{
            width:100%;
        }

        .nav-left a:hover{
            color:#ffd700;
        }

        .nav-right a{
            text-decoration:none;
            padding:8px 18px;
            background:#ff4d4d;
            color:white;
            border-radius:20px;
            transition:0.3s;
        }

        .nav-right a:hover{
            background:#cc0000;
            transform:scale(1.05);
        }
    </style>
</head>

<body>

<div class="navbar">

    <!-- Left Side -->
    <div class="nav-left">
        <a href="adminDashboard">DashBoard</a>
        <a href="adminVendorApproval">Vendor Permission</a>
        <a href="removeUser">Remove User</a>
        <a href="removeVendor">Remove Vendor</a>
        <a href="seeAllUsers">See All Users</a>
        <a href="seeAllVendors">See All Vendors</a>
    </div>

    <!-- Right Side -->
    <div class="nav-right">
        <a href="logoutServlet">Logout</a>
    </div>

</div>

</body>
</html>