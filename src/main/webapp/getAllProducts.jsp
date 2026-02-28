<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Product" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Products</title>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 95%;
            max-width: 1200px;
            margin: 40px auto;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #2563eb;
            font-weight: 700;
            font-size: 32px;
        }

        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
        }

        .product-card {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
            transition: 0.3s ease;
            display: flex;
            flex-direction: column;
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.15);
        }

        .product-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }

        .product-content {
            padding: 15px 20px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .product-content h3 {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #111827;
        }

        .product-content p {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 12px;
            flex: 1;
        }

        .product-details {
            display: flex;
            justify-content: space-between;
            font-size: 14px;
            margin-bottom: 12px;
            color: #374151;
        }

        .product-actions {
            display: flex;
            gap: 10px;
        }

        .btn {
            flex: 1;
            padding: 8px 0;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            text-align: center;
            cursor: pointer;
            text-decoration: none;
            transition: 0.3s;
        }

        .btn-update {
            background: #3b82f6;
            color: white;
        }

        .btn-update:hover {
            background: #2563eb;
        }

        .btn-delete {
            background: #ef4444;
            color: white;
        }

        .btn-delete:hover {
            background: #b91c1c;
        }

        .no-data {
            text-align: center;
            margin-top: 50px;
            color: #ef4444;
            font-weight: bold;
            font-size: 18px;
        }

        @media (max-width: 600px) {
            .products-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<jsp:include page="vendorNavbar.jsp"/>

<div class="container">
    <h2>All Products</h2>

    <%
        List<Product> products = (List<Product>) request.getAttribute("products");

        if (products == null || products.isEmpty()) {
    %>
        <div class="no-data">No Products Found</div>
    <%
        } else {
    %>

        <div class="products-grid">
            <%
                for(Product p : products){
            %>
                <div class="product-card">
                    <img src="<%= p.getProductImage() != null ? p.getProductImage() : "https://via.placeholder.com/300x200?text=No+Image" %>"
                         alt="<%= p.getProductName() %>">
                    <div class="product-content">
                        <h3><%= p.getProductName() %></h3>
                        <p><%= p.getProductDescription() %></p>
                        <div class="product-details">
                            <span>₹ <%= p.getProductPrice() %></span>
                            <span>Rating: <%= p.getProductRating() %>/5</span>
                        </div>
                        <div class="product-details">
                            <span>Available: <%= p.getAvailability() ? "Yes" : "No" %></span>
                            <span>Category: <%= p.getCategory() %></span>
                        </div>
                        <div class="product-actions">
                            <a href="updateProduct?id=<%= p.getId() %>" class="btn btn-update">Update</a>
                            <a href="deleteProduct?id=<%= p.getId() %>" class="btn btn-delete"
                               onclick="return confirm('Are you sure you want to delete this product?');">Delete</a>
                        </div>
                    </div>
                </div>
            <%
                }
            %>
        </div>

    <%
        }
    %>

</div>

</body>
</html>