<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Vendor" %>

<jsp:include page="adminNavbar.jsp" />

<%
    Integer totalUsers = (Integer) request.getAttribute("totalUsers");
    Integer totalVendors = (Integer) request.getAttribute("totalVendors");
    Integer pendingVendors = (Integer) request.getAttribute("pendingVendors");
    Integer approvedVendors = (Integer) request.getAttribute("approvedVendors");

    List<Vendor> vendors = (List<Vendor>) request.getAttribute("vendors");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* Reset & Fonts */
        * { margin:0; padding:0; box-sizing:border-box; }
        body {
            background: #eef2ff;
            font-family: 'Montserrat', sans-serif;
            color:#1e3c72;
            line-height:1.6;
        }

        .container {
            width:90%;
            margin:30px auto;
        }

        h2 {
            text-align:center;
            margin-bottom:30px;
            font-size:36px;
            font-weight:700;
            letter-spacing:1px;
        }

        /* Dashboard Cards */
        .card-container {
            display:flex;
            flex-wrap:wrap;
            justify-content:space-between;
            margin-bottom:50px;
        }

        .card {
            flex:1;
            margin:10px;
            padding:30px;
            border-radius:16px;
            text-align:center;
            box-shadow:0 8px 25px rgba(0,0,0,0.15);
            transition: all 0.3s ease;
            min-width:200px;
            color:white;
        }

        .card h3 {
            margin:0;
            font-size:40px;
            font-weight:700;
        }

        .card p {
            margin-top:10px;
            font-size:16px;
            font-weight:600;
            letter-spacing:0.5px;
        }

        .blue { background: linear-gradient(135deg, #667eea, #764ba2); }
        .green { background: linear-gradient(135deg, #28a745, #1f7a33); }
        .orange { background: linear-gradient(135deg, #fd7e14, #e36400); }
        .purple { background: linear-gradient(135deg, #6f42c1, #5a2fa2); }

        .card:hover {
            transform: translateY(-5px);
            box-shadow:0 12px 35px rgba(0,0,0,0.25);
        }

        /* Table Styles */
        table {
            width:100%;
            border-collapse: separate;
            border-spacing:0;
            border-radius:12px;
            overflow:hidden;
            box-shadow:0 8px 25px rgba(0,0,0,0.1);
            background: rgba(255,255,255,0.95);
            backdrop-filter: blur(6px);
            margin-bottom:50px;
            font-size:16px;
        }

        th, td {
            padding:16px 20px;
            text-align:center;
            font-family:'Montserrat', sans-serif; /* Apply font to all cells */
            font-weight:500;
        }

        th {
            background: linear-gradient(90deg, #667eea, #764ba2);
            color:white;
            text-transform: uppercase;
            font-weight:700;
            letter-spacing:1px;
        }

        td {
            color:#333;
        }

        tr:nth-child(even) td {
            background: rgba(102,126,234,0.05);
        }

        tr:hover td {
            background: rgba(102,126,234,0.1);
            transition:0.2s;
        }

        .no-data {
            text-align:center;
            padding:20px;
            font-size:16px;
            color:gray;
        }

        /* Status Badges */
        .status {
            padding:6px 14px;
            border-radius:12px;
            font-size:13px;
            font-weight:600;
            color:white;
            display:inline-block;
            font-family:'Montserrat', sans-serif; /* Font applied here as well */
        }

        .approved { background-color:#22c55e; }
        .pending { background-color:#f59e0b; }
        .rejected { background-color:#ef4444; }

        @media(max-width:768px) {
            .card-container { flex-direction: column; align-items:center; }
            .card { min-width:90%; }
            h2 { font-size:28px; }
        }

    </style>
</head>
<body>

<div class="container">

    <h2>📊 Admin Dashboard</h2>

    <!-- Summary Cards -->
    <div class="card-container">
        <div class="card blue">
            <h3><%= totalUsers != null ? totalUsers : 0 %></h3>
            <p>Total Users</p>
        </div>

        <div class="card green">
            <h3><%= totalVendors != null ? totalVendors : 0 %></h3>
            <p>Total Vendors</p>
        </div>

        <div class="card orange">
            <h3><%= pendingVendors != null ? pendingVendors : 0 %></h3>
            <p>Pending Vendors</p>
        </div>

        <div class="card purple">
            <h3><%= approvedVendors != null ? approvedVendors : 0 %></h3>
            <p>Approved Vendors</p>
        </div>
    </div>

    <!-- Recent Vendors Table -->
    <h3>Recent Vendor Registrations</h3>

    <table>
        <tr>
            <th>Business Name</th>
            <th>Owner</th>
            <th>Email</th>
            <th>Status</th>
        </tr>

        <%
            if(vendors != null && !vendors.isEmpty()){
                for(Vendor v : vendors){
        %>
        <tr>
            <td><%= v.getBusinessName() %></td>
            <td><%= v.getOwnerName() %></td>
            <td><%= v.getEmail() %></td>
            <td>
                <% String status = v.getStatus().name().toLowerCase(); %>
                <span class="status <%= status.equals("approved") ? "approved" : status.equals("pending") ? "pending" : "rejected" %>">
                    <%= v.getStatus().name() %>
                </span>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="4" class="no-data">No Vendor Data Available</td>
        </tr>
        <%
            }
        %>

    </table>

</div>

</body>
</html>