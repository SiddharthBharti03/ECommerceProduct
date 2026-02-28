<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Vendor" %>

<%
    List<Vendor> vendors = (List<Vendor>) request.getAttribute("vendors");
%>

<!DOCTYPE html>
<html>
<head>
    <title>All Vendors - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            min-height:100vh;
        }

        .container {
            width:90%;
            margin:40px auto;
        }

        h2 {
            text-align:center;
            color:white;
            margin-bottom:40px;
            font-size:32px;
            letter-spacing:1px;
        }

        .grid {
            display:grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap:25px;
        }

        .card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            border-radius:16px;
            padding:25px;
            color:white;
            box-shadow: 0 8px 30px rgba(0,0,0,0.2);
            transition: all 0.3s ease;
            position:relative;
            overflow:hidden;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 40px rgba(0,0,0,0.3);
        }

        .avatar {
            width:60px;
            height:60px;
            border-radius:50%;
            background:white;
            color:#2a5298;
            display:flex;
            align-items:center;
            justify-content:center;
            font-weight:600;
            font-size:22px;
            margin-bottom:15px;
        }

        .card h3 {
            margin-bottom:10px;
            font-weight:600;
        }

        .card p {
            margin:6px 0;
            font-size:14px;
            opacity:0.9;
        }

        .info-label {
            font-weight:500;
        }

        .no-vendors {
            text-align:center;
            color:white;
            font-size:18px;
            margin-top:50px;
        }

        @media(max-width:600px){
            h2 {
                font-size:24px;
            }
        }
    </style>
</head>
<body>

<jsp:include page="adminNavbar.jsp" />

<div class="container">
    <h2>🏢 All Vendors</h2>

    <div class="grid">
        <% if(vendors != null && !vendors.isEmpty()) {
            for(Vendor v : vendors) {
                String initials = "";
                if(v.getBusinessName() != null && !v.getBusinessName().isEmpty()){
                    String[] parts = v.getBusinessName().split(" ");
                    for(String part : parts){
                        initials += part.charAt(0);
                    }
                }
        %>

        <div class="card">
            <div class="avatar"><%= initials.toUpperCase() %></div>

            <h3><%= v.getBusinessName() %></h3>
            <p><span class="info-label">👤 Owner:</span> <%= v.getOwnerName() %></p>
            <p><span class="info-label">📧 Email:</span> <%= v.getEmail() %></p>
            <p><span class="info-label">📱 Phone:</span> <%= v.getPhone() != null ? v.getPhone() : "N/A" %></p>
            <p><span class="info-label">🏙 City:</span> <%= v.getCity() != null ? v.getCity() : "N/A" %></p>
        </div>

        <%  }
           } else { %>

            <div class="no-vendors">
                🚫 No vendors found.
            </div>

        <% } %>
    </div>
</div>

</body>
</html>