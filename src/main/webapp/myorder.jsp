<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.util.Map" %>
<%@ page import="entity.Order, entity.Product" %>

<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    Map<Integer, Product> productMap = (Map<Integer, Product>) request.getAttribute("productMap");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Orders</title>

   <style>
       body {
           margin: 0;
           font-family: 'Segoe UI', sans-serif;
           background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
       }

       .container {
           width: 90%;
           margin: 60px auto;
           background: #ffffff;
           padding: 40px;
           border-radius: 18px;
           box-shadow: 0 20px 60px rgba(0,0,0,0.35);
       }

       h2 {
           text-align: center;
           margin-bottom: 35px;
           font-size: 30px;
           letter-spacing: 1px;
           color: #1b2a49;
           position: relative;
       }

       h2::after {
           content: "";
           width: 80px;
           height: 4px;
           background: linear-gradient(to right, #c9a227, #f4e2a1);
           display: block;
           margin: 10px auto 0;
           border-radius: 4px;
       }

       table {
           width: 100%;
           border-collapse: collapse;
           border-radius: 12px;
           overflow: hidden;
       }

       th {
           background: #1b2a49;
           color: #f4e2a1;
           padding: 16px;
           font-size: 13px;
           text-transform: uppercase;
           letter-spacing: 1px;
       }

       td {
           padding: 16px;
           text-align: center;
           font-size: 14px;
           border-bottom: 1px solid #eee;
           color: #333;
       }

       tr {
           transition: all 0.3s ease;
       }

       tr:nth-child(even) {
           background: #f8f9fb;
       }

       tr:hover {
           background: #eef3f9;
           transform: scale(1.01);
           box-shadow: 0 8px 20px rgba(0,0,0,0.08);
       }

       .price {
           color: #0a7c42;
           font-weight: 600;
       }

       .total {
           color: #c9a227;
           font-weight: 700;
       }

       .date {
           color: #6c757d;
           font-size: 13px;
       }

       .no-orders {
           text-align: center;
           font-size: 18px;
           padding: 30px;
           color: #ffffff;
           background: rgba(255,255,255,0.1);
           border-radius: 12px;
           backdrop-filter: blur(8px);
       }

       @media(max-width: 768px) {
           table, thead, tbody, th, td, tr {
               display: block;
           }

           th {
               display: none;
           }

           tr {
               margin-bottom: 20px;
               background: #ffffff;
               padding: 20px;
               border-radius: 12px;
           }

           td {
               text-align: right;
               padding-left: 50%;
               position: relative;
           }

           td::before {
               position: absolute;
               left: 20px;
               width: 45%;
               font-weight: 600;
               text-align: left;
               color: #1b2a49;
           }

           td:nth-of-type(1)::before { content: "Order ID"; }
           td:nth-of-type(2)::before { content: "Product"; }
           td:nth-of-type(3)::before { content: "Price"; }
           td:nth-of-type(4)::before { content: "Quantity"; }
           td:nth-of-type(5)::before { content: "Total"; }
           td:nth-of-type(6)::before { content: "Order Date"; }
       }
   </style>
</head>

<body>

<jsp:include page="userNavbar.jsp" />

<div class="container">
    <h2>My Orders</h2>

    <% if(orders != null && !orders.isEmpty()) { %>
        <table>
            <tr>
                <th>Order ID</th>
                <th>Product</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Total</th>
                <th>Order Date</th>
            </tr>

            <% for(Order o : orders) {
                Product p = productMap.get(o.getId());
            %>
            <tr>
                <td>#<%= o.getId() %></td>
                <td><%= p != null ? p.getProductName() : "Unknown" %></td>
                <td class="price">$<%= p != null ? p.getProductPrice() : 0 %></td>
                <td><%= o.getQuantity() %></td>
                <td class="total">$<%= o.getTotalPrice() %></td>
                <td class="date"><%= o.getOrderDate() %></td>
            </tr>
            <% } %>

        </table>
    <% } else { %>
        <div class="no-orders">
            You haven't placed any orders yet.
        </div>
    <% } %>
</div>

</body>
</html>