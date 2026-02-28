<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Product" %>

<%
    String category = (String) request.getAttribute("categoryName");
    List<Product> products = (List<Product>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html>
<head>
    <title><%= category != null ? category : "Category" %> Products</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        *{ margin:0; padding:0; box-sizing:border-box; font-family:'Inter',sans-serif; }
        body{ background:#f5f7fb; color:#111827; }
        .container{ width:90%; margin:50px auto; }
        h2{ text-align:center; font-size:32px; font-weight:700; margin-bottom:40px; color:#2563eb; }
        .grid{ display:grid; grid-template-columns:repeat(auto-fill,minmax(280px,1fr)); gap:30px; }
        .card{ background:#fff; border-radius:15px; overflow:hidden; box-shadow:0 8px 25px rgba(0,0,0,0.1); display:flex; flex-direction:column; transition:0.3s; }
        .card:hover{ transform:translateY(-5px); box-shadow:0 15px 35px rgba(0,0,0,0.15); }
        .card img{ width:100%; height:200px; object-fit:cover; }
        .card-content{ padding:16px; display:flex; flex-direction:column; flex-grow:1; }
        .card-content h3{ font-size:18px; font-weight:600; margin-bottom:8px; color:#111827; }
        .card-content .price{ font-size:16px; font-weight:700; color:#2563eb; margin-bottom:8px; }
        .card-content .stock{ font-size:14px; font-weight:500; margin-bottom:12px; }
        .stock.in{ color:#10b981; }
        .stock.out{ color:#ef4444; }
        .card-content p{ font-size:14px; color:#6b7280; margin-bottom:12px; flex-grow:1; }
        .actions{ display:flex; justify-content:center; gap:12px; margin-top:auto; }
        .actions form button{ flex:1; padding:10px 0; font-size:14px; font-weight:500; border-radius:8px; border:none; cursor:pointer; transition:0.3s; }
        .add-cart{ background:#2563eb; color:white; }
        .add-cart:hover{ background:#1d4ed8; }
        .buy-now{ background:#10b981; color:white; }
        .buy-now:hover{ background:#059669; }
        .btn-disabled{ background:#9ca3af !important; cursor:not-allowed !important; color:white; }
        .empty{ text-align:center; font-size:18px; color:#6b7280; margin-top:40px; }
    </style>
</head>
<body>
<jsp:include page="userNavbar.jsp" />

<div class="container">
    <h2><%= category != null ? category : "Category" %> Products</h2>
    <div class="grid">
        <% if(products != null && !products.isEmpty()) {
            for(Product p : products){
                boolean outOfStock = (p.getStock() == null || p.getStock() <= 0);
                String imageUrl = p.getProductImage() != null ? p.getProductImage() : "https://via.placeholder.com/400x200?text=No+Image";
        %>
        <div class="card">
            <img src="<%= imageUrl %>" alt="<%= p.getProductName() %>">
            <div class="card-content">
                <h3><%= p.getProductName() %></h3>
                <p class="price">$<%= String.format("%.2f", p.getProductPrice()) %></p>
                <p class="stock <%= outOfStock ? "out" : "in" %>">
                    <%= outOfStock ? "Out of Stock" : "In Stock: " + p.getStock() %>
                </p>
                <p><%= p.getProductDescription() != null ? p.getProductDescription() : "No description available." %></p>

                <div class="actions">
                    <form action="addToCart" method="post">
                        <input type="hidden" name="productId" value="<%= p.getId() %>">
                        <button type="submit" class="<%= outOfStock ? "btn-disabled" : "add-cart" %>" <%= outOfStock ? "disabled" : "" %>>
                            <%= outOfStock ? "Out of Stock" : "Add to Cart" %>
                        </button>
                    </form>

                    <form action="buyNow" method="get">
                        <input type="hidden" name="productId" value="<%= p.getId() %>">
                        <button type="submit" class="<%= outOfStock ? "btn-disabled" : "buy-now" %>" <%= outOfStock ? "disabled" : "" %>>
                            <%= outOfStock ? "Out of Stock" : "Buy Now" %>
                        </button>
                    </form>
                </div>
            </div>
        </div>
        <% } } else { %>
            <p class="empty">No products available in this category.</p>
        <% } %>
    </div>
</div>
</body>
</html>