<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.Product" %>
<%@ page import="java.util.List" %>

<%
    List<Product> cart = (List<Product>) request.getAttribute("cart");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Confirm Cart Purchase</title>
</head>
<body>
<h2>Confirm Cart Purchase</h2>

<% if(cart != null && !cart.isEmpty()) { %>
    <form action="placeOrder" method="post">
        <input type="hidden" name="type" value="cart">
        <ul>
            <% for(Product p : cart){ %>
                <li><%= p.getProductName() %> - $<%= p.getProductPrice() %></li>
            <% } %>
        </ul>
        <button type="submit">Confirm All Orders</button>
    </form>
    <a href="cart.jsp">⬅ Back to Cart</a>
<% } else { %>
    <p>Your cart is empty.</p>
    <a href="userHome.jsp">⬅ Continue Shopping</a>
<% } %>

</body>
</html>