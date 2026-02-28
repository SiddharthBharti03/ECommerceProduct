<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Product" %>

<%
    List<Product> cart = (List<Product>) session.getAttribute("cart");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
    <style>
        body { font-family:'Segoe UI', sans-serif; background:#f4f6f9; margin:0; padding:20px; }
        h2 { text-align:center; color:#2a5298; margin-bottom:20px; }
        .cart-table { width:80%; margin:auto; border-collapse:collapse; }
        .cart-table th, .cart-table td { padding:12px 15px; text-align:center; border-bottom:1px solid #ccc; }
        .cart-table th { background:#667eea; color:white; }
        .total { text-align:right; margin-right:10%; font-size:18px; font-weight:bold; margin-top:15px; }
        .btn { padding:8px 14px; background:#28a745; color:white; text-decoration:none; border-radius:5px; margin-top:10px; display:inline-block; }
        .btn:hover { background:#218838; }
    </style>
</head>
<body>
<jsp:include page="userNavbar.jsp" />
<h2>Your Shopping Cart</h2>

<% if (cart != null && !cart.isEmpty()) { %>
    <table class="cart-table">
        <tr>
            <th>Product</th>
            <th>Price</th>
        </tr>
        <%
            double total = 0;
            for (Product p : cart) {
                total += p.getProductPrice();
        %>
        <tr>
            <td><%= p.getProductName() %></td>
            <td><%= p.getProductPrice() %></td>
        </tr>
        <% } %>
    </table>
    <div class="total">Total: <%= total %></div>
    <div style="text-align:center;">
        <a href="checkout.jsp" class="btn">Proceed to Checkout</a>
    </div>
<% } else { %>
    <p style="text-align:center; color:#555;">Your cart is empty.</p>
<% } %>

</body>
</html>