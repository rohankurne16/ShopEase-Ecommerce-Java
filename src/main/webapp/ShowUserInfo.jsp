<%@page import="com.TreckTrack.bin.Product"%>
<%@page import="com.TreckTrack.bin.Order"%>
<%@page import="com.TreckTrack.bin.Trekker"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>

<%
    Trekker t = (Trekker) request.getAttribute("user");
    ArrayList<Order> orders = (ArrayList<Order>) request.getAttribute("orderList");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin | Customer Info - TrekTrack</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { 
            margin:0; 
            font-family:Arial; 
            background:#1c1c24; 
            color:#fff;
        }
        .dashboard { 
            display: flex;
            padding:20px;
            gap:30px;
            min-height:100vh;
        }
        .left-column {
            width: 40%;
            min-width: 400px;
        }
        .right-column {
            width: 60%;
            flex: 1;
        }
        .profile-card { 
            background:#262632; 
            border-radius:20px; 
            padding:30px; 
            border:1px solid #333;
            position: sticky;
            top: 20px;
        }
        .profile-header {
            text-align: center;
            margin-bottom: 25px;
        }
        .profile-img-container {
            position:relative;
            display: inline-block;
            margin-bottom: 15px;
        }
        .profile-img { 
            width:150px; 
            height:150px; 
            border-radius:50%; 
            border:4px solid #4CAF50; 
            object-fit:cover;
        }
        .online-status { 
            width:25px; 
            height:25px; 
            background:#4CAF50; 
            border-radius:50%; 
            border:3px solid #262632; 
            position:absolute; 
            bottom:15px; 
            right:15px;
        }
        .username { 
            font-size:1.8em; 
            font-weight:700;
            margin-bottom: 5px;
        }
        .user-id { 
            color:#4CAF50; 
            font-weight:600; 
            margin-bottom:20px;
            font-size: 1.1em;
        }
        .profile-details {
            text-align: left;
            background: rgba(255,255,255,0.05);
            border-radius: 15px;
            padding: 20px;
            margin-top: 20px;
        }
        .detail-item {
            display: flex;
            align-items: flex-start;
            gap: 15px;
            padding: 12px 0;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .detail-item:last-child {
            border-bottom: none;
        }
        .detail-item i {
            width: 20px;
            color: #4CAF50;
            margin-top: 3px;
        }
        .detail-label {
            color: #aaa;
            min-width: 140px;
            font-weight: 500;
        }
        .detail-value {
            color: #fff;
            flex: 1;
            word-break: break-word;
        }
        .registration-info {
            text-align: center;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #333;
            color: #aaa;
            font-size: 0.9em;
        }
        .documents-section {
            margin-top: 25px;
            background: rgba(255,255,255,0.05);
            border-radius: 15px;
            padding: 20px;
        }
        .documents-title {
            font-size: 1.1em;
            font-weight: bold;
            margin-bottom: 15px;
            color: #4CAF50;
        }
        .document-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .document-item:last-child {
            border-bottom: none;
        }
        .document-name {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .document-value {
            color: #fff;
            font-weight: 500;
        }
        .orders-container {
            background:#262632;
            border-radius:20px;
            padding:30px;
            border:1px solid #333;
        }
        .orders-title {
            font-size: 1.8em;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid #4CAF50;
        }
        .order-card {
            background: rgba(255,255,255,0.05);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            border: 1px solid rgba(255,255,255,0.1);
        }
        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .order-id {
            color: #4CAF50;
            font-weight: bold;
            font-size: 1.1em;
        }
        .order-date {
            color: #aaa;
        }
        .order-status {
            display: inline-block;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.9em;
            font-weight: bold;
            background: #4CAF50;
            color: #000;
        }
        .order-total {
            text-align: right;
            font-size: 1.2em;
            font-weight: bold;
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid rgba(255,255,255,0.1);
        }
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 15px;
        }
        .product-card {
            background: rgba(0,0,0,0.3);
            border-radius: 10px;
            padding: 15px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .product-img {
            width: 50px;
            height: 50px;
            border-radius: 8px;
            object-fit: cover;
        }
        .product-info {
            flex: 1;
        }
        .product-name {
            font-weight: bold;
            margin-bottom: 5px;
        }
        .product-qty {
            color: #4CAF50;
            font-size: 0.9em;
        }
        .no-orders {
            text-align: center;
            padding: 40px;
            color: #aaa;
        }
        .back-btn { 
            display:inline-block; 
            padding:12px 25px; 
            background:#4CAF50; 
            color:#000; 
            text-decoration:none; 
            border-radius:8px; 
            font-weight:bold;
            margin-top:20px;
            width: 90%;
            text-align: center;
            transition: all 0.3s ease;
        }
        .back-btn:hover {
            background: #3d8b40;
            transform: translateY(-2px);
        }
        .section-title {
            font-size: 1.2em;
            font-weight: bold;
            margin: 25px 0 15px 0;
            color: #4CAF50;
            padding-bottom: 8px;
            border-bottom: 1px solid #333;
        }
    </style>
</head>
<body>
<div class="dashboard">
    
    <!-- Left Column - Profile (Instagram Style) -->
    <div class="left-column">
        <div class="profile-card">
            <div class="profile-header">
                <div class="profile-img-container">
                    <img src="<%= request.getContextPath() %>/images/<%= t.getImg() %>" class="profile-img"
                         onerror="this.src='<%= request.getContextPath() %>/images/placeholder.jpg';"/>
                    <div class="online-status"></div>
                </div>
                <div class="username"><%= t.getName() %></div>
                <div class="user-id">Trekker ID: #<%= t.getId() %></div>
            </div>
            
            <div class="profile-details">
                <h3 class="section-title">Personal Information</h3>
                <div class="detail-item">
                    <i class="fas fa-user"></i>
                    <span class="detail-label">Full Name:</span>
                    <span class="detail-value"><%= t.getName() %></span>
                </div>
                <div class="detail-item">
                    <i class="fas fa-envelope"></i>
                    <span class="detail-label">Email:</span>
                    <span class="detail-value"><%= t.getEmail() %></span>
                </div>
                <div class="detail-item">
                    <i class="fas fa-phone"></i>
                    <span class="detail-label">Contact:</span>
                    <span class="detail-value"><%= t.getContact() %></span>
                </div>
                
                
                
                <h3 class="section-title" style="margin-top: 25px;">Address Details</h3>
                <div class="detail-item">
                    <i class="fas fa-home"></i>
                    <span class="detail-label">Address:</span>
                    <span class="detail-value"><%= t.getAddress() %></span>
                </div>
                <div class="detail-item">
                    <i class="fas fa-city"></i>
                    <span class="detail-label">City:</span>
                    <span class="detail-value"><%= t.getCity() %></span>
                </div>
                <div class="detail-item">
                    <i class="fas fa-flag"></i>
                    <span class="detail-label">State:</span>
                    <span class="detail-value"><%= t.getState() %></span>
                </div>
                <div class="detail-item">
                    <i class="fas fa-mail-bulk"></i>
                    <span class="detail-label">Pincode:</span>
                    <span class="detail-value"><%= t.getPincode() %></span>
                </div>
                
                <div class="documents-section">
                    <h3 class="documents-title"><i class="fas fa-file-alt"></i> Other Details</h3>
                    <div class="document-item">
                        <div class="document-name">
                            <i class="fas fa-id-card"></i>
                            <span>Aadhar Card:</span>
                        </div>
                        <span class="document-value"><%= t.getAdhar() %></span>
                    </div>
                    <div class="document-item">
                        <div class="document-name">
                            <i class="fas fa-passport"></i>
                            <span>Country:</span>
                        </div>
                        <span class="document-value"><%= t.getCountry()%></span>
                    </div>
                    <!-- Add more document fields if they exist in your Trekker class -->
                </div>
                
               
               
            </div>
            
            <div class="registration-info">
                <i class="fas fa-calendar-alt"></i> Member since <%= t.getRegistration_date() %> at <%= t.getRegistration_time() %>
            </div>
            
            <a href="GetUserCount" class="back-btn"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </div>
    
    <!-- Right Column - Order History -->
    <div class="right-column">
        <div class="orders-container">
            <h2 class="orders-title"><i class="fas fa-history"></i> Order History</h2>
            
            <% if(orders != null && !orders.isEmpty()) { 
                for(Order o : orders) { %>
                <div class="order-card">
                    <div class="order-header">
                        <div>
                            <span class="order-id">Order #<%= o.getId() %></span>
                            <span class="order-date"> | <%= o.getOrderDate() %></span>
                        </div>
                        <span class="order-status"><%= o.getState() %></span>
                    </div>
                    
                    <div class="products-grid">
                        <% for(Product p : o.getProducts()) { %>
                        <div class="product-card">
                            <img src="<%= request.getContextPath() %>/images/<%= p.getImage() %>" class="product-img"
                                 onerror="this.src='<%= request.getContextPath() %>/images/placeholder.jpg';"/>
                            <div class="product-info">
                                <div class="product-name"><%= p.getName() %></div>
                                <div class="product-qty">Quantity: <%= p.getQuantity() %></div>
                                <% if(p.getPrice() != 0) { %>
                                <div class="product-qty">Price: ₹<%= p.getPrice() %></div>
                                <% } %>
                            </div>
                        </div>
                        <% } %>
                    </div>
                    
                    <div class="order-total">Total Amount: ₹<%= o.getTotalAmount() %></div>
                </div>
                <% } 
            } else { %>
                <div class="no-orders">
                    <i class="fas fa-shopping-cart fa-3x" style="margin-bottom: 20px; opacity: 0.5;"></i>
                    <h3>No Orders Found</h3>
                    <p>This customer hasn't placed any orders yet.</p>
                </div>
            <% } %>
        </div>
    </div>
    
</div>
</body>
</html>