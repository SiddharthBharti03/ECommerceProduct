<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Product" %>
<%@ page import="service.ProductService" %>
<%@ page import="service.ProductServiceImpl" %>

<%
    ProductService productService = new ProductServiceImpl();
    List<Product> products = productService.fetchAllProducts();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        *{ margin:0; padding:0; box-sizing:border-box; font-family:'Inter',sans-serif; }
        body{ background:#f5f7fb; color:#111827; }

        .container{ width:92%; max-width:1200px; margin:50px auto; }

        /* Hero Section */
        .hero{
            background: linear-gradient(135deg,#3b82f6,#6366f1);
            color:white;
            text-align:center;
            padding:60px 30px;
            border-radius:15px;
            margin-bottom:40px;
        }
        .hero h1{ font-size:38px; margin-bottom:15px; font-weight:700; line-height:1.2; }
        .hero p{ font-size:18px; margin-bottom:20px; line-height:1.6; max-width:800px; margin-left:auto; margin-right:auto; }
        .hero .highlight{ color:#fde68a; font-weight:600; }

        /* Product Grid */
        .grid{ display:grid; grid-template-columns:repeat(auto-fill,minmax(220px,1fr)); gap:25px; }

        .card{
            background:#ffffff; border-radius:14px; overflow:hidden;
            box-shadow:0 4px 15px rgba(0,0,0,0.06); transition:0.3s ease;
            display:flex; flex-direction:column;
        }
        .card:hover{ transform:translateY(-6px); box-shadow:0 12px 25px rgba(0,0,0,0.1); }
        .card img{ width:100%; height:190px; object-fit:cover; }

        .card-content{ padding:16px; display:flex; flex-direction:column; flex-grow:1; }
        .card-content h3{ font-size:16px; font-weight:600; color:#111827; margin-bottom:6px; }
        .stock{ font-size:14px; font-weight:500; margin-bottom:12px; }
        .stock.in{ color:#10b981; }
        .stock.out{ color:#ef4444; }

        .actions{text-align:center;}
        .actions a{
            display:inline-block; padding:8px 20px; font-size:14px;
            border-radius:8px; text-decoration:none; background:#2563eb; color:white;
            transition:0.3s;
        }
        .actions a:hover{ background:#1d4ed8; }

        .empty{text-align:center; color:#6b7280; font-size:16px; margin-top:20px;}

        @media (max-width:700px) {
            .hero h1{ font-size:28px; }
            .hero p{ font-size:16px; }
        }
    </style>
</head>
<body>

<jsp:include page="userNavbar.jsp" />

<div class="container">

    <!-- Hero Section with Attractive Paragraph -->
    <div class="hero">
        <h1>Discover the Best Shopping Experience!</h1>
        <p>
            Welcome to our store, where <span class="highlight">quality meets affordability</span>.
            Browse through our <span class="highlight">latest collection of electronics, fashion, and lifestyle products</span>.
            Whether you’re looking for the trendiest outfits, the coolest gadgets, or exclusive deals,
            we have it all in one place. Enjoy a seamless shopping journey and make every purchase count!
        </p>
    </div>

    <!-- Product Grid -->
    <div class="grid">
        <% if(products != null && !products.isEmpty()) {
            for(Product p : products) {
                boolean outOfStock = (p.getStock() == null || p.getStock() <= 0);
                String imageUrl = p.getProductImage() != null ? p.getProductImage() : "https://via.placeholder.com/400x190?text=No+Image";
        %>
        <div class="card">
            <img src="<%= imageUrl %>" alt="<%= p.getProductName() %>">
            <div class="card-content">
                <h3><%= p.getProductName() %></h3>
                <p class="stock <%= outOfStock ? "out" : "in" %>">
                    <%= outOfStock ? "Out of Stock" : "In Stock: " + p.getStock() %>
                </p>
                <div class="actions">
                    <a href="category?type=<%= p.getCategory() %>">View</a>
                </div>
            </div>
        </div>
        <% } } else { %>
            <p class="empty">No products available.</p>
        <% } %>
    </div>
</div>

</body>
</html>