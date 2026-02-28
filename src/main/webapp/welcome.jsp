<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String role = null;
    if(session != null) {
        role = (String) session.getAttribute("role");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Welcome - E-Shop</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Montserrat', sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            overflow: hidden;
        }

        body::before, body::after {
            content: '';
            position: absolute;
            border-radius: 50%;
            opacity: 0.15;
            animation: float 12s infinite ease-in-out;
        }

        body::before {
            width: 350px;
            height: 350px;
            background: #ff6a00;
            top: -120px;
            left: -120px;
        }

        body::after {
            width: 600px;
            height: 600px;
            background: #00c6ff;
            bottom: -200px;
            right: -200px;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(30px); }
        }

        .card {
            position: relative;
            background: white;
            padding: 50px 50px;
            width: 600px; /* wider card */
            max-width: 95%;
            border-radius: 25px;
            text-align: center;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            z-index: 1;
            animation: slideUp 1s ease-in-out;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(50px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .card h1 {
            font-size: 2.8rem;
            margin-bottom: 10px;
            color: #333;
        }

        .card p {
            margin-bottom: 25px;
            color: #555;
            font-size: 1.1rem;
        }

        .info {
            text-align: left;
            margin-bottom: 30px;
        }

        .info h3 {
            margin-bottom: 10px;
            color: #222;
        }

        .info ul {
            list-style: none;
            padding-left: 0;
        }

        .info ul li {
            margin-bottom: 8px;
            padding-left: 20px;
            position: relative;
            color: #555;
        }

        .info ul li::before {
            content: '✔';
            position: absolute;
            left: 0;
            color: #1cc88a;
        }

        .btn {
            display: inline-block;
            text-decoration: none;
            padding: 14px 25px;
            margin: 10px 10px 0 10px;
            border-radius: 50px;
            font-weight: 600;
            transition: all 0.3s ease;
            color: white;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }

        .login { background: linear-gradient(45deg, #1d2671, #c33764); }
        .user { background: linear-gradient(45deg, #11998e, #38ef7d); }
        .vendor { background: linear-gradient(45deg, #f7971e, #ffd200); color: #333; }
        .admin { background: linear-gradient(45deg, #e43a15, #e65245); }
        .vendorLogin { background: linear-gradient(45deg, #6a3093, #a044ff); }

        .btn:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 12px 25px rgba(0,0,0,0.3);
            opacity: 0.95;
        }

        @media (max-width: 768px) {
            .card { width: 90%; padding: 40px 25px; }
            .card h1 { font-size: 2.2rem; }
            .card p { font-size: 1rem; }
            .btn { padding: 12px 20px; font-size: 0.95rem; }
        }

        @media (max-width: 480px) {
            .card { padding: 30px 15px; }
            .card h1 { font-size: 1.8rem; }
            .card p { font-size: 0.95rem; }
            .btn { padding: 10px 18px; font-size: 0.9rem; }
        }
    </style>
</head>

<body>

<div class="card">
    <h1>Welcome to E-Shop</h1>
    <p>Your Ultimate Online Marketplace – Buy, Sell & Explore!</p>

    <div class="info">
        <h3>Why choose E-Shop?</h3>
        <ul>
            <li>Wide variety of products for all categories</li>
            <li>Secure and fast checkout process</li>
            <li>Trusted vendors and verified sellers</li>
            <li>Exclusive deals and offers for customers</li>
        </ul>
    </div>

    <% if(role == null) { %>
        <a href="userLogin.jsp" class="btn login">User Login</a>
        <a href="vendorLogin.jsp" class="btn vendorLogin">Vendor Login</a>
        <a href="userRegister.jsp" class="btn user">User Register</a>
        <a href="vendorRegister.jsp" class="btn vendor">Vendor Register</a>
    <% } else if("ADMIN".equals(role)) { %>
        <a href="admin/dashboard.jsp" class="btn admin">Go to Admin Dashboard</a>
    <% } else if("VENDOR".equals(role)) { %>
        <a href="vendor/dashboard.jsp" class="btn vendor">Go to Vendor Dashboard</a>
    <% } else { %>
        <a href="user/home.jsp" class="btn user">Go to Shop</a>
    <% } %>

</div>

</body>
</html>