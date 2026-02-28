<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Vendor" %>

<%
    List<Vendor> vendors = (List<Vendor>) request.getAttribute("vendors");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Remove Vendors</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins', sans-serif;
        }

        body {
            background: #f0f4f8;
            min-height:100vh;
        }

        .container {
            width:90%;
            margin:40px auto;
        }

        h2 {
            text-align:center;
            color:#1e3c72;
            margin-bottom:30px;
            font-size:32px;
            letter-spacing:1px;
        }

        table {
            width:100%;
            border-collapse: separate;
            border-spacing: 0;
            border-radius:12px;
            overflow:hidden;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            background:white;
            transition:0.3s;
        }

        th {
            background: linear-gradient(90deg, #667eea, #764ba2);
            color:white;
            padding:14px 20px;
            text-transform: uppercase;
            font-size:14px;
            letter-spacing:0.5px;
        }

        td {
            padding:12px 20px;
            text-align:center;
            color:#555;
            font-size:14px;
        }

        tr:nth-child(even) td {
            background:#f9f9f9;
        }

        tr:hover td {
            background: rgba(102,126,234,0.1);
        }

        a.remove-btn {
            padding:6px 14px;
            background: #ff4d4d;
            color:white;
            border-radius:8px;
            text-decoration:none;
            font-weight:500;
            transition:0.3s;
            display:inline-block;
        }

        a.remove-btn:hover {
            background:#cc0000;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }

        .no-vendors {
            text-align:center;
            color:#777;
            margin-top:30px;
            font-size:18px;
        }

        @media(max-width:768px){
            table, th, td {
                font-size:13px;
            }
            h2 {
                font-size:24px;
            }
        }
    </style>
</head>
<body>

<jsp:include page="adminNavbar.jsp" />

<div class="container">
    <h2>🛒 Remove Vendors</h2>

    <% if(vendors != null && !vendors.isEmpty()) { %>
        <table>
            <tr>
                <th>ID</th>
                <th>Business Name</th>
                <th>Owner Name</th>
                <th>Email</th>
                <th>Action</th>
            </tr>
            <% for(Vendor v : vendors) { %>
                <tr>
                    <td><strong><%= v.getId() %></strong></td>
                    <td><%= v.getBusinessName() %></td>
                    <td><%= v.getOwnerName() %></td>
                    <td><%= v.getEmail() %></td>
                    <td>
                        <a class="remove-btn" href="removeVendor?id=<%= v.getId() %>">Remove</a>
                    </td>
                </tr>
            <% } %>
        </table>
    <% } else { %>
        <div class="no-vendors">🚫 No vendors found.</div>
    <% } %>
</div>

</body>
</html>