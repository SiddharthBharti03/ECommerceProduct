<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Product" %>

<%
    List<Product> cart = (List<Product>) request.getAttribute("cart");
    Double total = (Double) request.getAttribute("total");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            background: linear-gradient(135deg, #1f4037, #99f2c8);
        }

        .container {
            width: 85%;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #1f4037;
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #1f4037;
            color: white;
            padding: 14px;
        }

        td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background: #f9f9f9;
        }

        .total {
            text-align: right;
            margin-top: 20px;
            font-size: 18px;
            font-weight: bold;
            color: #1f4037;
        }

        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.3s ease;
        }

        .confirm-btn {
            background: #28a745;
            color: white;
        }

        .confirm-btn:hover {
            background: #218838;
            transform: scale(1.05);
        }

        .remove-btn {
            background: #dc3545;
            color: white;
        }

        .remove-btn:hover {
            background: #c82333;
            transform: scale(1.05);
        }

        .no-cart {
            text-align: center;
            font-size: 18px;
            color: gray;
        }
    </style>
</head>

<body>

<jsp:include page="userNavbar.jsp" />

<div class="container">
    <h2>Checkout</h2>

    <% if(cart != null && !cart.isEmpty()) { %>

        <table>
            <tr>
                <th>Product</th>
                <th>Price</th>
                <th>Action</th>
            </tr>

            <% for(Product p : cart) { %>
            <tr>
                <td><%= p.getProductName() %></td>
                <td>$ <%= p.getProductPrice() %></td>
                <td>
                    <form action="removeFromCheckout" method="post">
                        <input type="hidden" name="productId" value="<%= p.getId() %>">
                        <button type="submit" class="btn remove-btn">Remove</button>
                    </form>
                </td>
            </tr>
            <% } %>

        </table>

        <div class="total">
            Total: $ <%= total %>
        </div>

        <form action="placeOrder" method="post" style="text-align:center; margin-top:20px;">
            <button type="submit" class="btn confirm-btn">Confirm Purchase</button>
        </form>

    <% } else { %>

        <div class="no-cart">
            Your cart is empty.
        </div>

    <% } %>

</div>

</body>
</html>