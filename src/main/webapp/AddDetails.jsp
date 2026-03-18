<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Variant</title>
    <style>
        body { font-family: Arial; background: #f5f5f5; }
        .box {
            width: 420px;
            margin: 40px auto;
            background: #fff;
            padding: 20px;
            border-radius: 6px;
        }
        select, input, button {
            width: 100%;
            padding: 8px;
            margin-top: 10px;
        }
        button {
            background: #111;
            color: #fff;
            border: none;
        }
    </style>
</head>
<body>

<div class="box">
    <h2>Add Size / Color Variant</h2>

    <%
        String productId = request.getParameter("productId");
    %>

    <form action="AddProductVariantServlet" method="post" enctype="multipart/form-data">

        <input type="hidden" name="productId" value="<%= productId %>">

        <label>Size</label>
        <select name="size" >
            <option value="">Select Size</option>
            <option value="S">Small (S)</option>
            <option value="L">Large (L)</option>
            <option value="08">08</option>
            <option value="10">10</option>
        </select>

        <label>Color</label>
        <select name="color" >
            <option value="">Select Color</option>
            <option value="Black">Black</option>
           
            <option value="Red">Red</option>
        </select>

        <label>Price</label>
        <input type="number" name="price" required>

        <label>Stock</label>
        <input type="number" name="stock" required>

        <label>Image 1</label>
        <input type="file" name="image1" required>

        <label>Image 2</label>
        <input type="file" name="image2" required>

        <label>Image 3</label>
        <input type="file" name="image3" required>

        <label>Image 4</label>
        <input type="file" name="image4" required>

        <button type="submit">Save Variant</button>

    </form>
</div>

</body>
</html>
