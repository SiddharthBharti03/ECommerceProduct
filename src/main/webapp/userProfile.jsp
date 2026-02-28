<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("userLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>User Profile</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">

    <style>

        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            background: #f8f5f0;
        }

        .container {
            width: 100%;
            display: flex;
            justify-content: center;
            margin-top: 50px;
        }

        .profile-card {
            width: 100%;
            max-width: 650px;   /* smaller width */
            background: #ffffff;
            border-radius: 16px;
            padding: 35px 40px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.08);
            border-top: 4px solid #bfa14a;
        }

        .profile-header {
            text-align: center;
            margin-bottom: 25px;
        }

        .profile-header h2 {
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            margin-bottom: 5px;
            color: #2c2c2c;
        }

        .role-status {
            font-size: 12px;
            color: #777;
        }

        .role-status span {
            color: #bfa14a;
            font-weight: 500;
            margin: 0 6px;
        }

        form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px 25px;
        }

        label {
            font-size: 12px;
            color: #666;
            margin-bottom: 4px;
            display: block;
        }

        input, textarea {
            width: 100%;
            padding: 8px 10px;   /* smaller inputs */
            font-size: 13px;
            border: 1px solid #e5e5e5;
            border-radius: 8px;
            background: #fafafa;
            transition: 0.3s;
        }

        input:focus, textarea:focus {
            border-color: #bfa14a;
            outline: none;
            background: #fff;
        }

        textarea {
            resize: none;
        }

        .full-width {
            grid-column: 1 / 3;
        }

        .btn {
            grid-column: 1 / 3;
            margin-top: 10px;
            padding: 9px;
            background: #2c2c2c;
            color: white;
            border: none;
            border-radius: 25px;
            font-size: 13px;
            letter-spacing: 1px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn:hover {
            background: #bfa14a;
            color: #2c2c2c;
        }

        @media(max-width: 768px) {
            .profile-card {
                margin: 0 15px;
            }
            form {
                grid-template-columns: 1fr;
            }
            .full-width, .btn {
                grid-column: 1;
            }
        }

    </style>
</head>
<body>

<jsp:include page="userNavbar.jsp" />

<div class="container">

    <div class="profile-card">

        <div class="profile-header">
            <h2><%= user.getFullName() %></h2>
            <div class="role-status">
                <span><%= user.getRole() %></span> |
                <span><%= user.getStatus() %></span>
            </div>
        </div>

        <form action="updateUserProfile" method="post">

            <div>
                <label>Full Name</label>
                <input type="text" name="fullName" value="<%= user.getFullName() %>" required>
            </div>

            <div>
                <label>Email</label>
                <input type="email" name="email" value="<%= user.getEmail() %>" readonly>
            </div>

            <div>
                <label>Phone</label>
                <input type="text" name="phone" value="<%= user.getPhone() %>">
            </div>

            <div>
                <label>City</label>
                <input type="text" name="city" value="<%= user.getCity() %>">
            </div>

            <div>
                <label>State</label>
                <input type="text" name="state" value="<%= user.getState() %>">
            </div>

            <div>
                <label>Pincode</label>
                <input type="text" name="pincode" value="<%= user.getPincode() %>">
            </div>

            <div class="full-width">
                <label>Address</label>
                <textarea name="address" rows="2"><%= user.getAddress() %></textarea>
            </div>

            <button type="submit" class="btn">UPDATE PROFILE</button>

        </form>

    </div>

</div>

</body>
</html>