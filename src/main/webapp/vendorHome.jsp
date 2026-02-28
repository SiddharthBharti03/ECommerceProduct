<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.Vendor" %>
<%@ page import="enums.Status" %>

<%
    Vendor vendor = (Vendor) session.getAttribute("vendor");

    if (vendor == null) {
        response.sendRedirect("vendorLogin.jsp");
        return;
    }

    String statusClass = "status-pending"; // default

    if (vendor.getStatus() != null) {

        if (vendor.getStatus() == Status.ACTIVE) {
            statusClass = "status-active";

        } else if (vendor.getStatus() == Status.BLOCKED) {
            statusClass = "status-blocked";

        } else if (vendor.getStatus() == Status.PENDING) {
            statusClass = "status-pending";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Vendor Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            min-height: 100vh;
        }

        .header {
            text-align: center;
            padding: 30px 20px;
            color: white;
        }

        .header h2 {
            font-size: 32px;
            font-weight: 600;
        }

        .container {
            width: 85%;
            max-width: 1100px;
            margin: 30px auto;
        }

        .dashboard-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(12px);
            border-radius: 15px;
            padding: 30px;
            color: white;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            transition: 0.3s ease;
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
        }

        .dashboard-card h3 {
            font-size: 24px;
            margin-bottom: 20px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .info-box {
            background: rgba(255, 255, 255, 0.2);
            padding: 15px 20px;
            border-radius: 10px;
        }

        .info-box strong {
            font-weight: 600;
        }

        .info-box p {
            margin-bottom: 8px;
        }

        /* Status Colors */

        .status-active {
            color: #2ecc71;
            font-weight: 600;
        }

        .status-pending {
            color: #f1c40f;
            font-weight: 600;
        }

        .status-blocked {
            color: #e74c3c;
            font-weight: 600;
        }

        .action-buttons {
            margin-top: 25px;
        }

        .btn {
            display: inline-block;
            padding: 10px 20px;
            border-radius: 25px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            margin-right: 10px;
            transition: 0.3s ease;
        }

        .btn-primary {
            background: #00c6ff;
            color: white;
        }

        .btn-primary:hover {
            background: #0072ff;
        }

        .btn-danger {
            background: #ff4b2b;
            color: white;
        }

        .btn-danger:hover {
            background: #ff1e00;
        }

    </style>
</head>

<body>

<jsp:include page="vendorNavbar.jsp" />

<div class="header">
    <h2>Vendor Dashboard</h2>
</div>

<div class="container">
    <div class="dashboard-card">

        <h3>Welcome, <%= vendor.getOwnerName() %> 👋</h3>

        <div class="info-grid">

            <div class="info-box">
                <p><strong>Business Name:</strong></p>
                <p><%= vendor.getBusinessName() %></p>
            </div>

            <div class="info-box">
                <p><strong>Email:</strong></p>
                <p><%= vendor.getEmail() %></p>
            </div>

            <div class="info-box">
                <p><strong>Phone:</strong></p>
                <p><%= vendor.getPhone() %></p>
            </div>

            <div class="info-box">
                <p><strong>GST Number:</strong></p>
                <p><%= vendor.getGstNumber() %></p>
            </div>

            <div class="info-box">
                <p><strong>Address:</strong></p>
                <p>
                    <%= vendor.getBusinessAddress() %>,
                    <%= vendor.getCity() %>,
                    <%= vendor.getState() %> -
                    <%= vendor.getPincode() %>
                </p>
            </div>

            <div class="info-box">
                <p><strong>Status:</strong></p>
                <p class="<%= statusClass %>">
                    <%= vendor.getStatus() %>
                </p>
            </div>

        </div>


    </div>
</div>

</body>
</html>