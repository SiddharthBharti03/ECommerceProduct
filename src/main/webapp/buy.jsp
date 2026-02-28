<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.Product" %>

<%
    Product product = (Product) request.getAttribute("product");
    double price = product.getProductPrice();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Confirm Purchase</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Inter', sans-serif; }
        body { background-color: #f4f6f9; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { background: #fff; width: 90%; max-width: 500px; border-radius: 12px; box-shadow: 0 15px 40px rgba(0,0,0,0.1); padding: 30px; }
        h2 { text-align: center; color: #2563eb; margin-bottom: 20px; font-size: 24px; }
        .product-info { display: flex; flex-direction: column; gap: 15px; margin-bottom: 30px; }
        .product-info p { font-size: 16px; color: #111827; }
        .product-info p strong { font-weight: 600; }
        .price { font-size: 20px; color: #10b981; font-weight: 700; }
        form { display: flex; flex-direction: column; gap: 15px; }
        button { padding: 12px 20px; font-size: 16px; background-color: #2563eb; color: #fff; border: none; border-radius: 8px; cursor: pointer; transition: 0.3s; font-weight: 600; }
        button:hover { background-color: #1d4ed8; }
        .back-link { text-align: center; display: block; margin-top: 10px; color: #6b7280; text-decoration: none; font-size: 14px; transition: 0.3s; }
        .back-link:hover { color: #111827; text-decoration: underline; }
        .summary { background-color: #f1f5f9; padding: 20px; border-radius: 8px; text-align: center; margin-bottom: 20px; }
        .summary span { font-size: 18px; font-weight: 600; color: #111827; }
    </style>
</head>
<body>

<div class="container">
    <h2>Confirm Your Purchase</h2>

    <div class="summary">
        <div class="product-info">
            <p>Product: <strong><%= product.getProductName() %></strong></p>
            <p class="price">Price: $<%= String.format("%.2f", price) %></p>
        </div>
    </div>

    <form action="placeOrder" method="post">
        <input type="hidden" name="type" value="buyNow">
        <input type="hidden" name="productId" value="<%= product.getId() %>">
        <button type="submit">Confirm Purchase</button>
    </form>

    <a href="userHome.jsp" class="back-link">⬅ Back to Products</a>
</div>

</body>
</html>