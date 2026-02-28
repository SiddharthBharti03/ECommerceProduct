<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.Vendor" %>

<%
    Vendor vendor = (Vendor) session.getAttribute("vendor");

    if (vendor == null) {
        response.sendRedirect("vendorLogin.jsp");
        return;
    }

    String fullName = vendor.getOwnerName();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Vendor Navbar</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins', sans-serif;
        }

        .navbar{
            display:flex;
            justify-content:space-between;
            align-items:center;
            padding:15px 40px;
            background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
            box-shadow:0 4px 10px rgba(0,0,0,0.3);
        }

        .nav-left a{
            text-decoration:none;
            color:white;
            margin-right:25px;
            font-weight:500;
            transition:0.3s;
            position:relative;
        }

        .nav-left a::after{
            content:"";
            position:absolute;
            left:0;
            bottom:-5px;
            width:0%;
            height:2px;
            background:#00ffcc;
            transition:0.3s;
        }

        .nav-left a:hover::after{
            width:100%;
        }

        .nav-left a:hover{
            color:#00ffcc;
        }

        .nav-right{
            display:flex;
            align-items:center;
            gap:20px;
        }

        .vendor-name{
            color:white;
            font-weight:600;
            background:rgba(255,255,255,0.2);
            padding:6px 15px;
            border-radius:20px;
        }

        .logout-btn{
            text-decoration:none;
            padding:8px 18px;
            background:#ff4d4d;
            color:white;
            border-radius:20px;
            transition:0.3s;
        }

        .logout-btn:hover{
            background:#cc0000;
            transform:scale(1.05);
        }
    </style>
</head>

<body>

<div class="navbar">

    <!-- Left Side -->
    <div class="nav-left">
        <a href="addProduct.jsp">Add Product</a>
        <a href="getAllProducts">Get All Products</a>
    </div>

    <!-- Right Side -->
    <div class="nav-right">
        <div class="vendor-name">
            👤 <%= fullName %>
        </div>
        <a href="logoutServlet" class="logout-btn">Logout</a>
    </div>

</div>

</body>
</html>