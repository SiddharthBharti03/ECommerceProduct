<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.Vendor" %>

<%
    Vendor vendor = (Vendor) session.getAttribute("vendor");

    if (vendor == null) {
        response.sendRedirect("vendorLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Product</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        body {
            background: #0f172a;
            min-height: 100vh;
            margin: 0;
        }

        /* Navbar adjustments */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 80px;
            background-color: #1e293b;
            z-index: 1000;
        }

        .page-wrapper {
            padding-top: 100px; /* space for navbar */
            display: flex;
            justify-content: center;
            padding-bottom: 50px;
        }

        .container {
            width: 100%;
            max-width: 700px;
            background: #1e293b;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 15px 50px rgba(0,0,0,0.5);
            color: #f8fafc;
        }

        h2 {
            text-align: center;
            font-size: 28px;
            color: #38bdf8;
            margin-bottom: 30px;
            font-weight: 600;
        }

        .form-group {
            margin-bottom: 20px;
            width: 100%;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-size: 14px;
            color: #cbd5e1;
            font-weight: 500;
        }

        input, select, textarea {
            width: 100%;
            padding: 12px 14px;
            border-radius: 10px;
            border: 1px solid #334155;
            background: #0f172a;
            color: #f8fafc;
            font-size: 14px;
            transition: all 0.3s ease;
            outline: none;
        }

        input:focus, select:focus, textarea:focus {
            border-color: #38bdf8;
            box-shadow: 0 0 8px rgba(56,189,248,0.3);
        }

        textarea {
            resize: none;
            height: 100px;
        }

        /* Two-column layout for Price & Rating */
        .row {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .row .form-group {
            flex: 1;
            min-width: 150px;
        }

        /* Submit button */
        .btn {
            display: block;
            margin: 25px auto 0 auto;
            padding: 12px 40px;
            font-size: 16px;
            font-weight: 600;
            border: none;
            border-radius: 25px;
            background: linear-gradient(135deg, #3b82f6, #6366f1);
            color: #fff;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 30px rgba(59,130,246,0.4);
        }

        /* Back link */
        .back {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #94a3b8;
            font-size: 14px;
            text-decoration: none;
        }

        .back:hover {
            color: #38bdf8;
        }

        @media (max-width: 700px) {
            .row {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<!-- Navbar -->
<jsp:include page="vendorNavbar.jsp" />

<!-- Page Content -->
<div class="page-wrapper">
    <div class="container">

        <h2>➕ Add New Product</h2>

        <form action="addProduct" method="post" enctype="multipart/form-data">

            <div class="form-group">
                <label>Product Name</label>
                <input type="text" name="productName" required>
            </div>

            <div class="form-group">
                <label>Description</label>
                <textarea name="productDescription" required></textarea>
            </div>

            <div class="row">
                <div class="form-group">
                    <label>Price (₹)</label>
                    <input type="number" step="0.01" name="productPrice" required>
                </div>

                <div class="form-group">
                    <label>Rating (0 - 5)</label>
                    <input type="number" step="0.1" min="0" max="5" name="productRating" required>
                </div>
            </div>

            <div class="form-group">
                <label>Stock Quantity</label>
                <input type="number" name="stock" min="0" required>
            </div>

            <div class="form-group">
                <label>Product Image</label>
                <input type="file" name="productImage" accept="image/*" required>
            </div>

            <div class="form-group">
                <label>Category</label>
                <select name="category" required>
                    <option value="">Select Category</option>
                    <option value="Shirts">Shirts</option>
                    <option value="T-Shirts">T-Shirts</option>
                    <option value="Jeans">Jeans</option>
                    <option value="Jackets">Jackets</option>
                    <option value="Sweaters">Sweaters</option>
                    <option value="Shorts">Shorts</option>
                    <option value="Laptop">Laptop</option>
                    <option value="Sportswear">Sportswear</option>
                    <option value="Sneakers">Sneakers</option>
                    <option value="Formal Shoes">Formal Shoes</option>
                    <option value="Boots">Boots</option>
                    <option value="Sandals">Sandals</option>
                    <option value="Bags">Bags</option>
                    <option value="Belts">Belts</option>
                    <option value="Hats">Hats</option>
                    <option value="Sunglasses">Sunglasses</option>
                    <option value="Watches">Watches</option>
                    <option value="Jewelry">Jewelry</option>
                    <option value="Perfumes">Perfumes</option>
                    <option value="Smartwatches">Smartwatches</option>
                    <option value="Headphones">Headphones</option>
                    <option value="Raincoats">Raincoats</option>
                    <option value="Winter Essentials">Winter Essentials</option>
                    <option value="Summer Essentials">Summer Essentials</option>
                </select>
            </div>

            <div class="form-group">
                <label>Availability</label>
                <select name="availability" required>
                    <option value="true">Available</option>
                    <option value="false">Out of Stock</option>
                </select>
            </div>

            <button type="submit" class="btn">Add Product</button>

        </form>

        <a href="vendorHome.jsp" class="back">⬅ Back to Dashboard</a>

    </div>
</div>

</body>
</html>