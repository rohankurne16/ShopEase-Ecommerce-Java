<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.TreckTrack.bin.Product" %>
<!DOCTYPE html>
<html>
<head>
<title>TrekTrack | Electronics</title>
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
    }
    
    .page-title {
        color: #4CAF50;
        font-size: 2.5em;
        margin-bottom: 10px;
    }
    
    .product-count {
        color: #ccc;
        font-size: 1.2em;
    }
    
   .products-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr); /* 4 products per row */
    gap: 30px;
    margin-bottom: 50px;
}

@media (max-width: 1200px) {
    .products-grid {
        grid-template-columns: repeat(3, 1fr); /* 3 per row on smaller screens */
    }
}

@media (max-width: 900px) {
    .products-grid {
        grid-template-columns: repeat(2, 1fr); /* 2 per row on tablets */
    }
}

@media (max-width: 600px) {
    .products-grid {
        grid-template-columns: 1fr; /* 1 per row on mobiles */
    }
}

.product-card {
    background: #262632;
    border-radius: 15px;
    overflow: hidden;
    display: flex;
    flex-direction: column;
    height: 100%;
    box-shadow: 0 10px 30px rgba(0,0,0,0.5);
    transition: transform 0.3s;
}

.product-card:hover {
    transform: translateY(-5px);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
}

.product-details {
    padding: 20px;
    display: flex;
    flex-direction: column;
    flex-grow: 1;
    justify-content: space-between;
}

.product-name {
    color: #4CAF50;
    font-size: 1.2em;
    margin: 0 0 10px 0;
}

.product-description {
    color: #ccc;
    font-size: 0.9em;
    margin-bottom: 15px;
    line-height: 1.4;
    flex-grow: 1;
    overflow: hidden;
}

.product-footer {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: 10px;
}

.product-price {
    color: #4CAF50;
    font-size: 1.3em;
    font-weight: bold;
}

.stock-status {
    font-size: 0.9em;
    padding: 5px 10px;
    border-radius: 15px;
}

.in-stock {
    background: #4CAF50;
    color: #000;
}

.out-stock {
    background: #ff4444;
    color: #fff;
}

.add-to-cart-btn {
    margin-top: 15px;
    padding: 12px;
    background: #4CAF50;
    color: #000;
    border: none;
    border-radius: 8px;
    font-weight: bold;
    cursor: pointer;
    text-align: center;
    width: 100%;
}

.add-to-cart-btn:hover {
    background: #43a047;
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
    }
    
    .no-products {
        text-align: center;
        padding: 50px;
        grid-column: 1 / -1;
    }
    
    .no-products h3 {
        color: #4CAF50;
        margin-bottom: 10px;
    }
</style>
</head>
<body>
    <%@ include file="header.jsp" %>
    
    <!-- ADDED DASHBOARD CONTAINER -->
    <div class="dashboard">
    
     <div style="background: linear-gradient(135deg, #FFFFFF 0%, #F5F7FA 30%, #E3E6F0 100%); height:600px;width: 90vw; margin-left: 13px; padding-left:40px;padding-right:40px; margin-bottom: 30px;  display: flex; align-items: center; justify-content: center; position: relative; overflow: hidden; box-shadow: 0 5px 30px rgba(0,0,0,0.05);">
            <!-- Content Container -->
            <div style="width: 100%; max-width: 1400px; display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 40px; padding: 0 40px; z-index: 1;">
                <!-- Text Content -->
                <div style="flex: 1; min-width: 300px; z-index: 2;">
                    <h1 style="color: #2D3748; font-size: 3.5em; margin-bottom: 25px; line-height: 1.2; font-weight: 800; letter-spacing: -1px;">Welcome to ShopEase</h1>
                    <p style="color: #4A5568; font-size: 1.4em; margin-bottom: 35px; line-height: 1.6; font-weight: 500;">Explore premium products across all categories. Quality meets style in our curated collection.</p>
                    
                    <!-- Features List -->
                    <div style="display: flex; flex-direction: column; gap: 18px; margin-bottom: 35px;">
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div style="width: 36px; height: 36px; background: linear-gradient(45deg, #4299E1, #3182CE); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 1.1em;">1</div>
                            <span style="color: #2D3748; font-weight: 500; font-size: 1.1em;">Wide range of product categories</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div style="width: 36px; height: 36px; background: linear-gradient(45deg, #ED8936, #DD6B20); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 1.1em;">2</div>
                            <span style="color: #2D3748; font-weight: 500; font-size: 1.1em;">Premium quality guaranteed</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div style="width: 36px; height: 36px; background: linear-gradient(45deg, #48BB78, #38A169); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 1.1em;">3</div>
                            <span style="color: #2D3748; font-weight: 500; font-size: 1.1em;">Fast shipping & easy returns</span>
                        </div>
                    </div>
                    
                    <!-- Call to Action Button -->
                    <a href="LoginPage.jsp" style="display: inline-block; padding: 18px 35px; background: linear-gradient(45deg, #4299E1, #667EEA); color: #FFFFFF; text-decoration: none; border-radius: 10px; font-weight: bold; font-size: 1.2em; transition: all 0.3s; box-shadow: 0 8px 20px rgba(66, 153, 225, 0.3);">Explore Categories</a>
                </div>
                
                <!-- Image Content -->
                <div style="flex: 1; min-width: 300px; display: flex; justify-content: center; z-index: 2;">
                    <div style="position: relative; width: 100%; max-width: 650px;">
                        <img src="<%= request.getContextPath() %>/images/mainshoe.jpg" alt="Premium Products" style="width: 100%; height: auto; filter: drop-shadow(0 20px 30px rgba(0,0,0,0.15)); transform: rotate(-5deg);">
                     
                        <!-- Floating Badge -->
                        <div style="position: absolute; top: 30px; right: 30px; background: linear-gradient(45deg, #ED8936, #C05621); color: #FFFFFF; padding: 14px 26px; border-radius: 50px; font-weight: bold; box-shadow: 0 8px 20px rgba(237, 137, 54, 0.3); font-size: 1em; z-index: 3; border: 3px solid white;">
                             TOP RATED
                        </div>
                        
                        <!-- Price Tag -->
                        <div style="position: absolute; bottom: 40px; left: 30px; background: #FFFFFF; color: #2D3748; padding: 20px 30px; border-radius: 15px; box-shadow: 0 15px 30px rgba(0,0,0,0.1); border: 2px solid #E2E8F0; z-index: 3;">
                            <div style="font-size: 1em; color: #718096; font-weight: 500; margin-bottom: 5px;">Special Offer</div>
                            <div style="display: flex; align-items: baseline; gap: 12px;">
                                <span style="font-size: 2.2em; font-weight: bold; color: #4299E1;">$89.99</span>
                                <span style="color: #A0AEC0; text-decoration: line-through; font-size: 1.2em;">$129.99</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            </div>
    
    <div class="container">
        <% 
            ArrayList<Product> products = (ArrayList<Product>) request.getAttribute("products");
            int totalProducts = (products != null) ? products.size() : 0;
        %>
        
        
        <% if (request.getAttribute("error") != null) { %>
    		<div style="color:red; text-align:center; margin-bottom:10px;">
     			   	<%= request.getAttribute("error") %>
    		</div>
		<% } %>
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title">
                <% if(products != null && !products.isEmpty()) { %>
                    <%= products.get(0).getCategory()+" Section" %> 
                <% } else { %>
                    Products
                <% } %>
            </h1>
            <p class="product-count"><%= totalProducts %> products found</p>
        </div>
        
       <div class="products-grid">
<% if(products != null && !products.isEmpty()) {
    for(Product p : products) {
        String imageName = p.getImage();
        if (imageName != null && imageName.contains("\\")) {
            imageName = imageName.substring(imageName.lastIndexOf("\\") + 1);
        }
%>

	<a href="ShowDetailServlet?pid=<%= p.getId() %>" style="text-decoration:none; color:inherit;">
		
		
	
		<div class="product-card">
    <img src="<%= request.getContextPath() %>/images/<%= imageName != null ? imageName : "placeholder.jpg" %>" 
         alt="<%= p.getName() %>" class="product-image"
         onerror="this.src='<%= request.getContextPath() %>/images/placeholder.jpg';">

    <div class="product-details">
        <div class="wlist" style="display: flex; justify-content: space-between; align-items: center;">
            <h3 class="product-name"><%= p.getName() %></h3>
            <form action="WishlistServlet" method="post">
                <button type="submit" style="background: none; border: none; font-size: 16px; cursor: pointer;">❤️</button>
                <input type="hidden" name="id" value="<%= p.getId() %>">
            </form>
        </div>

        <p class="product-description">
            <%= p.getDescription() != null && p.getDescription().length() > 100 ? 
                p.getDescription().substring(0, 100) + "..." : p.getDescription() %>
        </p>


        
    </div>
</div>
	
	
	
	</a> 
<% } } else { %>
<div class="no-products">
    <h3>No Products Found</h3>
    <p>Please check back later or explore other categories.</p>
    <a href="LoginPage.jsp" class="back-btn" style="margin-top: 20px;">Browse Other Categories</a>
</div>
<% } %>
</div>

        
        <!-- Back Button at Bottom -->
        <div style="text-align: center; margin-top: 30px;">
            <a href="LoginPage.jsp" class="back-btn">← Back to All Categories</a>
        </div>
    </div>
    
    <!-- CLOSING DASHBOARD CONTAINER -->
    </div>
</body>
</html>