<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Product" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("prds");
%>
<!DOCTYPE html>
<html>
<head>
    <title>All Products</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap');

        body {
            margin: 0;
            font-family: 'Roboto', sans-serif;
            background: #f0f4f8;
        }

        .container {
            width: 90%;
            margin: 40px auto;
        }

        h2 {
            text-align: center;
            color: #2a5298;
            margin-bottom: 25px;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 20px;
        }

        .card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 6px 15px rgba(0,0,0,0.08);
            transition: 0.3s;
            display: flex;
            flex-direction: column;
        }

        .card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        }

        .card img {
            width: 100%;
            height: 120px;
            object-fit: cover;
        }

        .card-content {
            padding: 10px 12px;
            flex-grow: 1;
        }

        .card-content h3 {
            margin: 6px 0 5px;
            color: #2a5298;
            font-size: 16px;
        }

        .card-content p {
            color: #555;
            font-size: 12px;
            margin-bottom: 8px;
        }

        .card-content .price {
            font-weight: bold;
            color: #1e3c72;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .card-content a {
            display: inline-block;
            text-decoration: none;
            background: #2a5298;
            color: white;
            padding: 6px 12px;
            border-radius: 8px;
            font-size: 12px;
            transition: 0.3s;
        }

        .card-content a:hover {
            background: #1e3c72;
        }

        @media(max-width: 600px) {
            .grid {
                grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
                gap: 15px;
            }
            .card img {
                height: 100px;
            }
            .card-content h3 {
                font-size: 14px;
            }
            .card-content p,
            .card-content .price,
            .card-content a {
                font-size: 11px;
            }
        }
    </style>
</head>
<body>

<jsp:include page="userNavbar.jsp" />

<div class="container">
    <h2>All Products</h2>

    <div class="grid">
        <% if(products != null && !products.isEmpty()) {
            for(Product p : products) { %>
                <div class="card">
                    <img src="https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?auto=format&fit=crop&w=500&q=80" alt="<%= p.getProductName() %>">
                    <div class="card-content">
                        <h3><%= p.getProductName() %></h3>
                        <p><%= p.getProductDescription() != null ? p.getProductDescription() : "No description available." %></p>
                        <p class="price">$<%= p.getProductPrice() %></p>
                        <a href="productDetails?id=<%= p.getId() %>">View</a>
                    </div>
                </div>
        <%      }
           } else { %>
            <p style="text-align:center; grid-column: 1 / -1; color:#555;">No products available.</p>
        <% } %>
    </div>
</div>

</body>
</html>