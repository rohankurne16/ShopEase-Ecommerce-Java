<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Admin | Add Product</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #1c1c24;
        color: #fff;
    }

    .dashboard {
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 40px;
    }

    .form-card {
        background: #262632;
        width: 480px;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.5);
    }

    .form-card h2 {
        text-align: center;
        color: #4CAF50;
        margin-bottom: 25px;
    }

    label {
        display: block;
        margin: 12px 0 6px;
        font-weight: bold;
        color: #ccc;
    }

    input, textarea, select {
        width: 100%;
        padding: 10px 12px;
        border-radius: 8px;
        border: 1px solid #444;
        background: #1c1c24;
        color: #fff;
        outline: none;
    }

    textarea {
        resize: none;
    }

    input:focus, textarea:focus, select:focus {
        border-color: #4CAF50;
    }

    button {
        width: 100%;
        margin-top: 20px;
        padding: 12px;
        border-radius: 10px;
        border: none;
        background: #4CAF50;
        color: #000;
        font-weight: bold;
        font-size: 16px;
        cursor: pointer;
        transition: background 0.3s, transform 0.2s;
    }

    button:hover {
        background: #43a047;
        transform: translateY(-2px);
    }
</style>
</head>

<body>



<div class="dashboard">
    <div class="form-card">
        <h2>Add New Product</h2>

        <form action="AddProductServlet" method="post" enctype="multipart/form-data">

            <label>Product Name</label>
            <input type="text" name="name" required>

            <label>Category</label>
            <select name="category" required>
                <option value="">-- Select Category --</option>
                <option> Shoes</option>
                <option> Electronics</option>
                <option> Grocery </option>
                 <option> Sports & Outdoor </option>
                  <option> Toys  </option>
                <option>Books </option>
                <option> Beauty & Health</option>
            </select>

            <label>Price ($)</label>
            <input type="number" step="0.01" name="price" required>

         
            <label>Description</label>
            <textarea rows="4" name="description"></textarea>

            <label>Product Image</label>
            <input type="file" name="image" accept="image/*" required>

            <button type="submit">➕ Add Product</button>
        </form>
    </div>
</div>

</body>
</html>
