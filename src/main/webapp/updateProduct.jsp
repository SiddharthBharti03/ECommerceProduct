<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="entity.Product" %>

<!DOCTYPE html>
<html>
<head>
    <title>Update Product</title>

    <style>
        body{
            font-family: Arial;
            background:#f4f6f9;
        }

        .container{
            width:40%;
            margin:50px auto;
            background:white;
            padding:25px;
            box-shadow:0 4px 10px rgba(0,0,0,0.1);
        }

        h2{
            text-align:center;
            color:#2a5298;
        }

        input, select{
            width:100%;
            padding:8px;
            margin:8px 0;
        }

        button{
            width:100%;
            padding:10px;
            background:#2a5298;
            color:white;
            border:none;
            cursor:pointer;
        }

        button:hover{
            background:#1e3c72;
        }
    </style>
</head>

<body>

<jsp:include page="vendorNavbar.jsp"/>

<div class="container">

    <h2>Update Product</h2>

    <%
        Product product = (Product) request.getAttribute("product");
    %>

    <form action="updateProduct" method="post">

        <input type="hidden" name="id" value="<%= product.getId() %>" />

        Name:
        <input type="text" name="name"
               value="<%= product.getProductName() %>" required />

        Description:
        <input type="text" name="description"
               value="<%= product.getProductDescription() %>" required />

        Price:
        <input type="text" name="price"
               value="<%= product.getProductPrice() %>" required />

        Available:
        <select name="availability">
            <option value="true"
                <%= product.getAvailability() ? "selected" : "" %>>
                Yes
            </option>
            <option value="false"
                <%= !product.getAvailability() ? "selected" : "" %>>
                No
            </option>
        </select>
        Stock:
        <div class="form-group">
            <label>Stock Quantity</label>
            <input type="number" name="stock" value="<%= product.getStock() %>" min="0" required>
        </div>
        Rating:
        <input type="text" name="rating"
               value="<%= product.getProductRating() %>" required />

        Category:
            <input type="text" name="category"
                   value="<%= product.getCategory() %>"
                   readonly
                   style="background:#e9ecef; color:#495057; cursor:not-allowed;" />

        <button type="submit">Update Product</button>

    </form>

</div>

</body>
</html>