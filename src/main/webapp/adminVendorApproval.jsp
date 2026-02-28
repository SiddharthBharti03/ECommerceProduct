<%@ page import="java.util.List" %>
<%@ page import="entity.Vendor" %>
<%@ page import="entity.User" %>
<%@ page import="enums.Role" %>

<%
    User admin = (User) session.getAttribute("user");
    if(admin == null || admin.getRole() != Role.ADMIN){
        response.sendRedirect("login.jsp");
        return;
    }

    List<Vendor> vendors = (List<Vendor>) request.getAttribute("vendors");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Vendor Approval</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins', sans-serif;
        }

        body{
            background: linear-gradient(135deg, #eef2ff, #f0f4f8);
            min-height:100vh;
        }

        .container{
            width:90%;
            margin:120px auto 40px auto;
        }

        h2{
            text-align:center;
            margin-bottom:30px;
            color:#1e3c72;
            font-size:32px;
            letter-spacing:0.5px;
        }

        table{
            width:100%;
            border-collapse: separate;
            border-spacing:0;
            border-radius:12px;
            overflow:hidden;
            box-shadow:0 8px 25px rgba(0,0,0,0.1);
            background: rgba(255,255,255,0.9);
            backdrop-filter: blur(8px);
            transition:0.3s;
        }

        th, td{
            padding:14px 18px;
            text-align:center;
            font-size:14px;
        }

        th{
            background: linear-gradient(90deg, #667eea, #764ba2);
            color:white;
            text-transform: uppercase;
            font-weight:600;
        }

        tr:nth-child(even) td{
            background: rgba(102,126,234,0.05);
        }

        tr:hover td{
            background: rgba(102,126,234,0.1);
            transition:0.2s;
        }

        a.approve-btn, a.reject-btn{
            padding:6px 16px;
            border-radius:20px;
            font-size:12px;
            font-weight:500;
            text-decoration:none;
            transition:0.3s;
            display:inline-block;
        }

        a.approve-btn{
            background: linear-gradient(90deg, #22c55e, #16a34a);
            color:white;
        }

        a.approve-btn:hover{
            background: linear-gradient(90deg, #16a34a, #15803d);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        a.reject-btn{
            background: linear-gradient(90deg, #ef4444, #dc2626);
            color:white;
            margin-left:5px;
        }

        a.reject-btn:hover{
            background: linear-gradient(90deg, #dc2626, #b91c1c);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        .no-data{
            text-align:center;
            margin-top:40px;
            font-size:18px;
            color:gray;
        }

        @media(max-width:768px){
            table, th, td{
                font-size:13px;
            }
            h2{
                font-size:24px;
            }
        }

    </style>
</head>

<body>

<jsp:include page="adminNavbar.jsp" />

<div class="container">

<h2> Pending Vendor Requests</h2>

<% if(vendors != null && !vendors.isEmpty()) { %>

<table>
    <tr>
        <th>ID</th>
        <th>Business Name</th>
        <th>Owner</th>
        <th>Email</th>
        <th>Phone</th>
        <th>City</th>
        <th>Action</th>
    </tr>

    <% for(Vendor v : vendors){ %>
    <tr>
        <td><strong><%= v.getId() %></strong></td>
        <td><%= v.getBusinessName() %></td>
        <td><%= v.getOwnerName() %></td>
        <td><%= v.getEmail() %></td>
        <td><%= v.getPhone() %></td>
        <td><%= v.getCity() %></td>
        <td>
            <a class="approve-btn"
               href="approveVendor?id=<%= v.getId() %>&action=approve">
               Approve
            </a>

            <a class="reject-btn"
               href="rejectVendor?id=<%= v.getId() %>&action=reject">
               Reject
            </a>
        </td>
    </tr>
    <% } %>

</table>

<% } else { %>

<div class="no-data">
     No Pending Vendors
</div>

<% } %>

</div>

</body>
</html>