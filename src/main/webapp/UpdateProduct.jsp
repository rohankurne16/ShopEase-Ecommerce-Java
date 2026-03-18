<%@page import="com.TreckTrack.bin.Product"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Product - Admin</title>
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #1c1c24;
            color: #fff;
        }
        
        .dashboard {
            padding: 20px 40px;
            display: flex;
            flex-direction: column;
            gap: 30px;
            min-height: 100vh;
        }
        
        /* Admin Header */
        .admin-header {
            background: linear-gradient(135deg, #262632 0%, #1c1c24 100%);
            padding: 30px 40px;
            border-radius: 15px;
            margin-bottom: 30px;
            border: 1px solid #33333d;
            box-shadow: 0 5px 20px rgba(0,0,0,0.3);
        }
        
        .header-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
        }
        
        .header-left {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .admin-icon {
            font-size: 2.5em;
            color: #4CAF50;
        }
        
        .header-text h1 {
            color: #fff;
            margin: 0;
            font-size: 2em;
            font-weight: 600;
        }
        
        .header-text p {
            color: #aaa;
            margin: 5px 0 0 0;
            font-size: 1em;
        }
        
        /* Page Header */
        .page-header {
            text-align: center;
            margin-bottom: 40px;
            padding: 20px 0;
        }
        
        .page-title {
            color: #4CAF50;
            font-size: 2.5em;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }
        
        .page-title i {
            font-size: 1.2em;
        }
        
        /* Update Layout */
        .update-container {
            display: flex;
            justify-content: center;
            align-items: stretch; /* Make both containers same height */
            gap: 40px;
            flex-wrap: wrap;
            margin-bottom: 50px;
        }
        
        /* Both containers same size */
        .info-container, .update-form-container {
            width: 480px; /* Same width */
            min-height: 680px; /* Same minimum height */
            background: #262632;
            border-radius: 15px;
            border: 1px solid #33333d;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            padding: 30px;
            display: flex;
            flex-direction: column;
        }
        
        /* Current Info Container */
        .info-header {
            color: #4CAF50;
            font-size: 1.5em;
            margin-bottom: 25px;
            text-align: center;
            padding-bottom: 15px;
            border-bottom: 2px solid #4CAF50;
        }
        
        /* Decorative Circular Image */
        .circular-image-container {
            display: flex;
            justify-content: center;
            margin: 20px 0 30px 0;
        }
        
        .circular-image-wrapper {
            width: 200px;
            height: 200px;
            border-radius: 50%;
            padding: 10px;
            background: linear-gradient(45deg, #4CAF50, #2d2d39);
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 25px rgba(76, 175, 80, 0.3);
        }
        
        .circular-image {
            width: 180px;
            height: 180px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid #262632;
        }
        
        /* Info Grid */
        .info-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 15px;
            margin-top: 20px;
        }
        
        .info-item {
            background: #1c1c24;
            padding: 15px;
            border-radius: 10px;
            border: 1px solid #33333d;
        }
        
        .info-label {
            color: #4CAF50;
            font-size: 0.9em;
            font-weight: 600;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .info-value {
            color: #fff;
            font-size: 1em;
            word-break: break-word;
        }
        
        .stock-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 15px;
            font-size: 0.9em;
            font-weight: 600;
            margin-top: 5px;
        }
        
        .in-stock {
            background: rgba(76, 175, 80, 0.2);
            color: #4CAF50;
            border: 1px solid #4CAF50;
        }
        
        .out-stock {
            background: rgba(255, 68, 68, 0.2);
            color: #ff4444;
            border: 1px solid #ff4444;
        }
        
        /* Update Form Container */
        .form-header {
            color: #4CAF50;
            font-size: 1.5em;
            margin-bottom: 25px;
            text-align: center;
            padding-bottom: 15px;
            border-bottom: 2px solid #4CAF50;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-label {
            display: block;
            color: #fff;
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 0.95em;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .form-input, .form-select, .form-textarea {
            width: 100%;
            padding: 12px 15px;
            background: #1c1c24;
            border: 1px solid #33333d;
            border-radius: 8px;
            color: #fff;
            font-size: 1em;
            transition: border-color 0.3s ease;
        }
        
        .form-input:focus, .form-select:focus, .form-textarea:focus {
            outline: none;
            border-color: #4CAF50;
        }
        
        .form-textarea {
            height: 100px;
            resize: vertical;
        }
        
        .file-input-container {
            position: relative;
        }
        
        .file-input {
            padding: 10px;
            background: #1c1c24;
            border: 1px solid #33333d;
            border-radius: 8px;
            color: #aaa;
            width: 100%;
        }
        
        .file-input::file-selector-button {
            background: #4CAF50;
            color: #000;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            margin-right: 15px;
        }
        
        .preview-img {
            margin-top: 15px;
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 50%;
            border: 3px solid #4CAF50;
            display: block;
        }
        
        .update-btn {
            width: 100%;
            padding: 15px;
            background: #4CAF50;
            color: #000;
            border: none;
            border-radius: 8px;
            font-size: 1.1em;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: auto; /* Push button to bottom */
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        
        .update-btn:hover {
            background: #43a047;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.3);
        }
        
        /* Error Message */
        .error-message {
            text-align: center;
            padding: 40px;
            background: #262632;
            border-radius: 15px;
            border: 1px solid #33333d;
            margin: 50px auto;
            max-width: 500px;
        }
        
        .error-message i {
            font-size: 3em;
            color: #ff4444;
            margin-bottom: 20px;
        }
        
        .error-message h3 {
            color: #fff;
            margin-bottom: 15px;
            font-size: 1.8em;
        }
        
        /* Back Button */
        .back-section {
            text-align: center;
            margin: 40px 0;
        }
        
        .back-btn {
            display: inline-block;
            padding: 12px 25px;
            background: #4CAF50;
            color: #000;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: all 0.3s ease;
            font-size: 1em;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .back-btn:hover {
            background: #43a047;
            transform: translateX(-5px);
        }
        
        @media (max-width: 1100px) {
            .update-container {
                flex-direction: column;
                align-items: center;
            }
            
            .info-container, .update-form-container {
                width: 100%;
                max-width: 600px;
            }
        }
        
        @media (max-width: 768px) {
            .dashboard {
                padding: 20px;
            }
            
            .admin-header {
                padding: 20px;
            }
            
            .info-container, .update-form-container {
                padding: 20px;
                min-height: auto;
            }
            
            .circular-image-wrapper {
                width: 150px;
                height: 150px;
            }
            
            .circular-image {
                width: 130px;
                height: 130px;
            }
        }
    </style>
</head>
<body>

<div class="dashboard">
    <!-- Admin Header -->
    <div class="admin-header">
        <div class="header-content">
            <div class="header-left">
                <div class="admin-icon">
                    <i class="fas fa-edit"></i>
                </div>
                <div class="header-text">
                    <h1>Admin Dashboard</h1>
                    <p>Update product information</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Page Header -->
    <div class="page-header">
        <div class="page-title">
            <i class="fas fa-sync-alt"></i> Update Product
        </div>
    </div>

<%
    Product p = (Product) request.getAttribute("product");

    if(p != null){
        String imageName = p.getImage();
        if (imageName != null && imageName.contains("\\")) {
            imageName = imageName.substring(imageName.lastIndexOf("\\") + 1);
        }
        String imagePath = request.getContextPath() + "/images/" + imageName;
%>

    <div class="update-container">
        <!-- Current Product Info -->
        <div class="info-container">
            <div class="info-header">
                <i class="fas fa-info-circle"></i> Current Information
            </div>
            
            <!-- Decorative Circular Image -->
            <div class="circular-image-container">
                <div class="circular-image-wrapper">
                    <img src="<%= imagePath %>" 
                         class="circular-image"
                         onerror="this.src='<%= request.getContextPath() %>/images/placeholder.jpg';"
                         alt="Product">
                </div>
            </div>
            
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-cube"></i> Product Name
                    </div>
                    <div class="info-value"><%= p.getName() %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-tag"></i> Category
                    </div>
                    <div class="info-value"><%= p.getCategory() %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-indian-rupee-sign"></i> Price
                    </div>
                   <div class="info-value">&#8377;<%= String.format("%.2f", p.getPrice()) %></div>

                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-box"></i> Stock
                    </div>
                    
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-align-left"></i> Description
                    </div>
                    <div class="info-value"><%= p.getDescription() %></div>
                </div>
            </div>
        </div>

        <!-- Update Form -->
        <div class="update-form-container">
            <div class="form-header">
                <i class="fas fa-edit"></i> Update Information
            </div>
            
            <form action="UpdateProductServlet" method="post" enctype="multipart/form-data" id="updateForm">
                <input type="hidden" name="product_id" value="<%= p.getId() %>">
                
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-cube"></i> Product Name
                    </label>
                    <input type="text" name="name" class="form-input" placeholder="Enter new product name" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-tag"></i> Category
                    </label>
                    <select name="category" class="form-select" required>
                        <option value="">-- Select Category --</option>
                        <option value="Shoes">Shoes</option>
                        <option value="Electronics">Electronics</option>
                        <option value="Grocery">Grocery</option>
                        <option value="Sports">Sports</option>
                        <option value="Books">Books</option>
                         <option value="Home & Kitchen">Home & Kitchen</option>
                        <option value="Sports">Sports & Outdoors</option>
                  
                        <option value="Beauty & Health">Beauty & Health</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-indian-rupee-sign"></i> Price (₹)
                    </label>
                    <input type="text" name="price" class="form-input" placeholder="Enter new price" required>
                </div>
                
               
                
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-align-left"></i> Description
                    </label>
                    <textarea name="desc" class="form-textarea" placeholder="Enter new product description" required></textarea>
                </div>
                
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-image"></i> Product Image
                    </label>
                    <div class="file-input-container">
                        <input type="file" name="image" class="file-input" accept="image/*" onchange="previewImage(this)">
                        <small style="color: #aaa; display: block; margin-top: 5px;">
                            Upload new image only if you want to change
                        </small>
                        <img id="imagePreview" class="preview-img" style="display: none;">
                    </div>
                </div>
                
                <button type="submit" class="update-btn">
                    <i class="fas fa-sync-alt"></i> Update Product
                </button>
            </form>
        </div>
    </div>

<%
    } else {
%>
    <div class="error-message">
        <i class="fas fa-exclamation-circle"></i>
        <h3>Product Not Found</h3>
        <p>The product you're trying to update could not be found.</p>
    </div>
<%
    }
%>

    <!-- Back Button -->
    <div class="back-section">
        <a href="GetUserCount" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>
</div>

<script>
    function previewImage(input) {
        const preview = document.getElementById('imagePreview');
        if (input.files && input.files[0]) {
            const reader = new FileReader();
            reader.onload = function(e) {
                preview.src = e.target.result;
                preview.style.display = 'block';
            }
            reader.readAsDataURL(input.files[0]);
        } else {
            preview.style.display = 'none';
        }
    }
</script>

</body>
</html>