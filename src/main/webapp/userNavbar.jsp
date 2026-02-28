<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    entity.User user = (entity.User) session.getAttribute("user");

    if(user == null){
        response.sendRedirect("userLogin.jsp");
        return;
    }

    String userName = user.getFullName();
%>

<!DOCTYPE html>
<html>
<head>
    <title>User Navbar</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Inter',sans-serif;
        }

        body{
            margin:0;
        }

        /* 🔥 PREMIUM NAVBAR */
        .navbar{
            position:sticky;
            top:0;
            z-index:1000;
            display:flex;
            justify-content:space-between;
            align-items:center;
            padding:16px 60px;
            background: linear-gradient(135deg, #0f172a, #1e293b);
            color:white;
            box-shadow:0 8px 25px rgba(0,0,0,0.4);
        }

        /* LOGO */
        .logo{
            font-size:22px;
            font-weight:700;
            letter-spacing:1px;
        }

        .logo span{
            color:#fbbf24; /* Gold accent */
        }

        /* LEFT LINKS */
        .nav-left{
            display:flex;
            gap:35px;
            align-items:center;
        }

        .nav-left a{
            text-decoration:none;
            color:#e5e7eb;
            font-weight:500;
            font-size:14px;
            transition:0.3s ease;
            position:relative;
        }

        .nav-left a:hover{
            color:#fbbf24;
        }

        .nav-left a::after{
            content:"";
            position:absolute;
            width:0%;
            height:2px;
            bottom:-6px;
            left:0;
            background:#fbbf24;
            transition:0.3s;
        }

        .nav-left a:hover::after{
            width:100%;
        }

        /* RIGHT SECTION */
        .nav-right{
            display:flex;
            align-items:center;
            gap:25px;
        }

        .nav-right a{
            text-decoration:none;
            font-size:14px;
            color:#e5e7eb;
            transition:0.3s;
        }

        .nav-right a:hover{
            color:#fbbf24;
        }

        /* USERNAME BADGE */
        .username{
            background:rgba(255,255,255,0.1);
            padding:6px 16px;
            border-radius:20px;
            font-size:13px;
            font-weight:600;
            backdrop-filter:blur(6px);
        }

        /* LOGOUT BUTTON */
        .logout-btn{
            padding:6px 16px;
            border-radius:20px;
            border:none;
            background:#fbbf24;
            color:#0f172a;
            font-weight:600;
            font-size:13px;
            cursor:pointer;
            transition:0.3s ease;
        }

        .logout-btn:hover{
            background:#f59e0b;
            transform:scale(1.05);
        }

        /* RESPONSIVE */
        @media(max-width:768px){
            .navbar{
                flex-direction:column;
                gap:15px;
                padding:20px;
            }

            .nav-left{
                gap:15px;
            }
        }

    </style>
</head>

<body>

<div class="navbar">

    <!-- LOGO -->
    <div class="logo">
        E<span>Shop</span>
    </div>

    <!-- LEFT LINKS -->
    <div class="nav-left">
        <a href="userHome.jsp">Home</a>
        <a href="userProfile.jsp">Profile</a>
    </div>

    <!-- RIGHT SIDE -->
    <div class="nav-right">

        <a href="myOrders">My Orders</a>

        <span class="username">
            <%= userName %>
        </span>

        <form action="logoutUser" method="post">
            <button type="submit" class="logout-btn">Logout</button>
        </form>

    </div>

</div>

</body>
</html>