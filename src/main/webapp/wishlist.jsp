<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.TreckTrack.bin.Product"%>
<%@page import="java.util.ArrayList"%>
   
<!DOCTYPE html>
<html>
<head>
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
            flex-wrap: wrap;
            justify-content: center;
            position: relative;
            z-index: 1;
            margin-top: 0;
            transition: all 0.4s;
            min-height: 100vh;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }
        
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
        
        .product-count {
            color: #ccc;
            font-size: 1.2em;
            background: #262632;
            padding: 8px 20px;
            border-radius: 20px;
            display: inline-block;
            margin-top: 10px;
        }
        
        /* Products Grid */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
            margin-bottom: 50px;
        }
        
        .product-card {
            background: #262632;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: 1px solid #33333d;
        }
        
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.6);
            border-color: #4CAF50;
        }
        
        .product-image {
            width: 100%;
            height: 250px;
            object-fit: cover;
            border-bottom: 1px solid #33333d;
        }
        
        .product-details {
            padding: 20px;
        }
        
        .product-name {
            color: #fff;
            font-size: 1.2em;
            margin: 0 0 10px 0;
            font-weight: 600;
            height: 40px;
            overflow: hidden;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }
        
        .product-description {
            color: #aaa;
            font-size: 0.9em;
            margin-bottom: 15px;
            line-height: 1.5;
            height: 60px;
            overflow: hidden;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
        }
        
        .product-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
        
        .product-price {
            color: #4CAF50;
            font-size: 1.5em;
            font-weight: bold;
        }
        
        .stock-status {
            font-size: 0.9em;
            padding: 5px 12px;
            border-radius: 15px;
            font-weight: 600;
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
        
        .add-to-cart-btn {
            display: block;
            width: 100%;
            padding: 12px;
            background: #4CAF50;
            color: #000;
            border: none;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 1em;
        }
        
        .add-to-cart-btn:hover {
            background: #43a047;
            transform: scale(1.02);
        }
        
        .add-to-cart-btn:disabled {
            background: #666;
            cursor: not-allowed;
        }
        
        .back-btn {
            display: inline-block;
            padding: 12px 25px;
            background: #4CAF50;
            color: #000;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            margin-bottom: 30px;
            transition: all 0.3s ease;
        }
        
        .back-btn:hover {
            background: #43a047;
            transform: translateX(-5px);
        }
        
        .no-products {
            text-align: center;
            padding: 50px;
            grid-column: 1 / -1;
            background: #262632;
            border-radius: 15px;
            margin: 50px 0;
        }
        
        .no-products h3 {
            color: #4CAF50;
            margin-bottom: 20px;
            font-size: 2em;
        }
        
        .no-products p {
            color: #aaa;
            margin-bottom: 30px;
            font-size: 1.1em;
        }
        
        .wishlist-header {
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
        
        .wishlist-icon {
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
        
        .actions {
            display: flex;
            gap: 15px;
        }
        
        .action-btn {
            padding: 10px 20px;
            background: #33333d;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .action-btn:hover {
            background: #4CAF50;
            color: #000;
        }
        
        .wlist {
            display: flex;
            flex-direction: row;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
        
        .remove-btn {
            background: transparent;
            border: none;
            color: #ff4444;
            cursor: pointer;
            font-size: 1.2em;
            transition: transform 0.3s ease;
        }
        
        .remove-btn:hover {
            transform: scale(1.2);
        }
        
        @media (max-width: 1200px) {
            .products-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }
        
        @media (max-width: 768px) {
            .products-grid {
                grid-template-columns: 1fr;
            }
            
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .header-left {
                justify-content: center;
            }
        }
    </style>	
	
    <title>My Wishlist - TrekTrack</title>
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

 <%@ include file="header.jsp" %>
    
    <!-- DASHBOARD CONTAINER -->
    <div class="dashboard">
    
    <!-- Wishlist Header -->
    <div class="wishlist-header">
        <div class="header-content">
            <div class="header-left">
                <div class="wishlist-icon">
                    <i class="fas fa-heart"></i>
                </div>
                <div class="header-text">
                    <h1>My Wishlist</h1>
                    <p>Save items you love for later</p>
                </div>
            </div>
            <div class="actions">
                
                <button class="action-btn" onclick="clearWishlist()">
                    <i class="fas fa-trash"></i> Clear All
                </button>
            </div>
        </div>
    </div>

    <!-- Wishlist Content -->
    <div class="page-header">
        <div class="page-title">
            <i class="fas fa-heart"></i> Saved Items
        </div>
        
        
        <%
    String wishlistMsg = (String) request.getAttribute("error");
    if (wishlistMsg != null) {
        String color = wishlistMsg.contains("❤️") ? "#4CAF50" : "red";
%>
    <div style="color: <%= color %>; text-align:center; margin-bottom:10px;">
        <%= wishlistMsg %>
    </div>
<%
    }
%>
        
        
        
        
        
        
        
        
        
        
        
        
        <% 
            ArrayList<Product> products = (ArrayList<Product>)request.getAttribute("wish");
            if(products != null && !products.isEmpty()) {
        %>
        <div class="product-count">
            <%= products.size() %> <%= products.size() == 1 ? "item" : "items" %> in wishlist
        </div>
        <% } %>
    </div>
    
    <!-- Products Grid -->
    <div class="products-grid">
        <% 
            if(products != null && !products.isEmpty()) {
                for(Product p : products) {
                    // Clean up image name
                    String imageName = p.getImage();
                    if (imageName != null && imageName.contains("\\")) {
                        imageName = imageName.substring(imageName.lastIndexOf("\\") + 1);
                    }
        %>
        <div class="product-card">
            <img src="<%= request.getContextPath() %>/images/<%= imageName != null ? imageName : "placeholder.jpg" %>" 
                 alt="<%= p.getName() %>" 
                 class="product-image"
                 onerror="this.src='<%= request.getContextPath() %>/images/placeholder.jpg';">
            
            <div class="product-details">
                <div class="wlist">
                    <h3 class="product-name"><%= p.getName() %></h3>
                    <button class="remove-btn" onclick="removeFromWishlist(<%= p.getId() %>)" title="Remove from wishlist">
                        <i class="fas fa-times"></i>
                    </button>
                </div>
                
                <p class="product-description">
                    <%= p.getDescription() != null && p.getDescription().length() > 100 ? 
                        p.getDescription().substring(0, 100) + "..." : p.getDescription() %>
                </p>
                
               
                
               <form action="ShowDetailServlet" method="post">
   			 			<input type="hidden" name="pid" value="<%= p.getId() %>">

    						<button type="submit" class="add-to-cart-btn" style="background: white; border: none; cursor: pointer;">View
   						 	</button>
				</form>
            </div>
        </div>
        <% 
                }
            } else { 
        %>
        <div class="no-products">
            <i class="fas fa-heart-broken" style="font-size: 4em; color: #4CAF50; margin-bottom: 20px;"></i>
            <h3>Your Wishlist is Empty</h3>
            <p>Start adding items you love to your wishlist!</p>
            <a href="LoginPage.jsp" class="back-btn" style="margin-top: 20px;">
                <i class="fas fa-shopping-bag"></i> Browse Products
            </a>
        </div>
        <% } %>
    </div>
    
    <!-- Back Button -->
    <% if(products != null && !products.isEmpty()) { %>
    <div style="text-align: center; margin-top: 20px; margin-bottom: 50px;">
        <a href="LoginPage.jsp" class="back-btn">
            <i class="fas fa-arrow-left"></i> Continue Shopping
        </a>
    </div>
    <% } %>
    
    </div>
    
    <script>
        function removeFromWishlist(productId) {
            if(confirm('Are you sure you want to remove this item from your wishlist?')) {
              
                window.location.href = 'RemoveWishlist?productId=' + productId;
            }
        }
        
      
        
        function clearWishlist() {
            if(confirm('Are you sure you want to clear your entire wishlist?')) {
            window.location.href = 'ClearWishlistServlet';
            }
        }
    </script>

</body>
</html>