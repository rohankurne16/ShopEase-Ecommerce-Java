<%@ page import="java.util.ArrayList" %>
<%@ page import="com.TreckTrack.bin.Order" %>
<%@ page import="com.TreckTrack.bin.Product" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>

<%   
	Trekker logguser = (Trekker)session.getAttribute("loggeduser");
%>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - TrekTrack</title>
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
            flex-wrap: wrap;
            justify-content: center;
            position: relative;
            z-index: 1;
            margin-top: 0;
            transition: all 0.4s;
            min-height: 100vh;
        }
        
        /* Orders Header */
        .orders-header {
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
        
        .orders-icon {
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
        
        .orders-count {
            color: #ccc;
            font-size: 1.2em;
            background: #262632;
            padding: 8px 20px;
            border-radius: 20px;
            display: inline-block;
            margin-top: 10px;
        }
        
        /* Orders Grid */
        .orders-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
            gap: 30px;
            margin-bottom: 50px;
        }
        
        .order-card {
            background: #262632;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: 1px solid #33333d;
              min-height: 400px;
              
        }
        
        .order-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.6);
            border-color: #4CAF50;
        }
        
        .order-header {
            padding: 20px;
            background: linear-gradient(135deg, #2d2d39, #3a3a4a);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #33333d;
        }
        
        .order-info h3 {
            font-size: 18px;
            margin-bottom: 8px;
            color: #4CAF50;
        }
        
        .order-date {
            font-size: 14px;
            color: #aaa;
        }
        
        .order-status {
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
        }
        
        .status-delivered {
            background: rgba(76, 175, 80, 0.2);
            color: #4CAF50;
            border: 1px solid #4CAF50;
        }
        
        .status-processing {
            background: rgba(255, 152, 0, 0.2);
            color: #ff9800;
            border: 1px solid #ff9800;
        }
        
        .status-pending {
            background: rgba(255, 68, 68, 0.2);
            color: #ff4444;
            border: 1px solid #ff4444;
        }
        
        /* Order Products */
        .order-products {
            padding: 25px;
            max-height: 400px;
            overflow-y: auto;
        }
        
        .product-item {
            display: flex;
            align-items: center;
            padding: 15px;
            margin-bottom: 15px;
            background: #1c1c24;
            border-radius: 10px;
            border: 1px solid #33333d;
        }
        
        .product-item:last-child {
            margin-bottom: 0;
        }
        
        .product-img {
            width: 80px;
            height: 80px;
            border-radius: 8px;
            object-fit: cover;
            margin-right: 20px;
            border: 1px solid #33333d;
        }
        
        .product-details {
            flex: 1;
        }
        
        .product-name {
            font-weight: 600;
            margin-bottom: 8px;
            color: #fff;
        }
        
        .product-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 14px;
        }
        
        .product-price {
            color: #4CAF50;
            font-weight: 600;
        }
        
        .product-qty {
            background: rgba(76, 175, 80, 0.2);
            color: #4CAF50;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 13px;
            border: 1px solid rgba(76, 175, 80, 0.3);
        }
        
        /* Order Footer */
        .order-footer {
            padding: 20px;
            background: #1c1c24;
            border-top: 1px solid #33333d;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .total-amount {
            font-size: 1.5em;
            font-weight: 700;
            color: #4CAF50;
        }
        
        /* Cancel Button */
        .cancel-btn {
            padding: 12px 25px;
            background: #e74c3c;
            color: #fff;
            font-weight: 700;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(231, 76, 60, 0.3);
        }
        
        .cancel-btn:hover {
            background: #c0392b;
            transform: translateY(-2px);
            box-shadow: 0 6px 14px rgba(192, 57, 43, 0.5);
        }
        
        /* Empty Orders State */
        .empty-orders {
            text-align: center;
            padding: 60px 40px;
            background: #262632;
            border-radius: 15px;
            margin: 50px 0;
            border: 1px solid #33333d;
        }
        
        .empty-orders i {
            font-size: 5em;
            color: #4CAF50;
            margin-bottom: 20px;
        }
        
        .empty-orders h2 {
            color: #fff;
            margin-bottom: 20px;
            font-size: 2.5em;
            font-weight: 600;
        }
        
        .empty-orders p {
            color: #aaa;
            margin-bottom: 30px;
            font-size: 1.2em;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.6;
        }
        
        .shop-btn {
            display: inline-block;
            padding: 15px 30px;
            background: #4CAF50;
            color: #000;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            margin-top: 20px;
            transition: all 0.3s ease;
            font-size: 1.1em;
        }
        
        .shop-btn:hover {
            background: #43a047;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.3);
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
        }
        
        .back-btn:hover {
            background: #43a047;
            transform: translateX(-5px);
        }
        
        /* Scrollbar Styling */
        .order-products::-webkit-scrollbar {
            width: 6px;
        }
        
        .order-products::-webkit-scrollbar-track {
            background: #1c1c24;
            border-radius: 3px;
        }
        
        .order-products::-webkit-scrollbar-thumb {
            background: #4CAF50;
            border-radius: 3px;
        }
        
        .order-products::-webkit-scrollbar-thumb:hover {
            background: #43a047;
        }
        
        @media (max-width: 768px) {
            .dashboard {
                padding: 20px;
            }
            
            .orders-grid {
                grid-template-columns: 1fr;
            }
            
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .header-left {
                justify-content: center;
            }
            
            .order-footer {
                flex-direction: column;
                gap: 20px;
                text-align: center;
            }
            
            .product-item {
                flex-direction: column;
                text-align: center;
            }
            
            .product-img {
                margin-right: 0;
                margin-bottom: 15px;
                width: 100%;
                height: 150px;
            }
     }
            
    .Orderrow {
	    background: #262632;
	    border-radius: 15px;
	    padding: 25px 40px;
	    margin: 30px 0;
	    border: 1px solid #33333d;
	    display: flex;
	    align-items: center;
	    justify-content: space-around;
	    gap: 15px;
	}

	.order-filter-btn {
	    padding: 12px 25px;
	    background: #33333d;
	    color: #fff;
	    text-decoration: none;
	    border-radius: 8px;
	    font-weight: 600;
	    transition: all 0.3s ease;
	    border: 1px solid transparent;
	    text-align: center;
	    min-width: 150px;
	}

	.order-filter-btn:hover {
	    background: #4CAF50;
	    color: #000;
	    border-color: #4CAF50;
	    transform: translateY(-2px);
	}

   @media (max-width: 768px) {
    .Orderrow {
        flex-direction: column;
        padding: 20px;
    }

    .order-filter-btn {
        width: 100%;
        min-width: auto;
    }
}

    
     
    </style>
</head>
<body>


<!-- Include header -->
<%@ include file="header.jsp" %>

<div class="dashboard">
    <!-- Orders Header -->
    <div class="orders-header">
        <div class="header-content">
            <div class="header-left">
                <div class="orders-icon">
                    <i class="fas fa-box-open"></i>
                </div>
                <div class="header-text">
                    <h1>My Orders</h1>
                    <p>Track and manage your purchases</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Page Header -->
    <div class="page-header">
        <div class="page-title">
            <i class="fas fa-receipt"></i> Order History
        </div>
        <%
            ArrayList<Order> orders = (ArrayList<Order>) session.getAttribute("showcanorder");
            if (orders != null && !orders.isEmpty()) {
                int totalOrders = orders.size();
        %>
        <div class="orders-count">
            <%= totalOrders %> order<%= totalOrders > 1 ? "s" : "" %> found
        </div>
        <% } %>
    </div>
    
    <div class="Orderrow">
    		
    		<a href="ShowMyOrderPendingServlet" class="order-filter-btn">Placed Orders</a>
    		<a href="ShowOrderServlet" class="order-filter-btn">Completed Orders</a>
    		<a href="ShowMyOrderCanServlet" class="order-filter-btn">Cancelled Orders</a>
	</div>

    <%
        if (orders != null && !orders.isEmpty()) {
    %>
    
    <!-- Orders Grid -->
    <div class="orders-grid">
        <%
            for (Order o : orders) {
                double orderTotal = 0;
                for(Product p : o.getProducts()) {
                    orderTotal += p.getPrice() * p.getQuantity();
                }
                
                String statusClass = "status-processing";
                String status = o.getStatus();
                if(status != null) {
                    status = status.toLowerCase();
                    if(status.contains("delivered") || status.contains("completed")) {
                        statusClass = "status-delivered";
                    } else if(status.contains("pending") || status.contains("processing")) {
                        statusClass = "status-processing";
                    } else {
                        statusClass = "status-pending";
                    }
                }
        %>
        
        <div class="order-card">
            <div class="order-header">
                <div class="order-info">
                   <!--   <h3>Order #<%= o.getId() %></h3> -->
                    <p class="order-date">Placed on: <%= o.getOrderDate() %></p>
                </div>
                <div class="order-status <%= statusClass %>">
                    <%= o.getStatus() %>
                </div>
            </div>
            
            <div class="order-products">
                <%
                    for(Product p : o.getProducts()) {
                        double productTotal = p.getPrice() * p.getQuantity();
                        String imageName = p.getImage();
                        if (imageName != null && imageName.contains("\\")) {
                            imageName = imageName.substring(imageName.lastIndexOf("\\") + 1);
                        }
                %>
                <div class="product-item">
                    <img src="<%= request.getContextPath() %>/images/<%= imageName %>" 
                         alt="<%= p.getName() %>" 
                         class="product-img"
                         onerror="this.src='<%= request.getContextPath() %>/images/placeholder.jpg';">
                    <div class="product-details">
                        <div class="product-name"><%= p.getName() %></div>
                        <div class="product-meta">
                            <div class="product-price">₹<%= productTotal %></div>
                            <div>
                                <span class="product-qty">Qty: <%= p.getQuantity() %></span>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
            
         <!--   <div class="order-footer">
                <div class="total-amount">
                    Total: ₹<%= String.format("%.2f", orderTotal) %>
                </div>
                <form action="CancleOrderServlet" method="post">
                    <input type="hidden" name="order_id" value="<%= o.getId() %>">
                    <button type="submit" class="cancel-btn">
                        Cancel Order
                    </button>
                </form>
            </div>
            
            -->  
        </div>
        <%
            }
        %>
    </div>
    
    <%
        } else {
    %>
    
    <!-- Empty Orders State -->
    <div class="empty-orders">
        <i class="fas fa-box-open"></i>
        <h2>No Cancelled Orders Yet</h2>
        <p>You haven't cancelled any orders with us yet. Start shopping to discover amazing products!</p>
        <a href="LoginPage.jsp" class="shop-btn">
            <i class="fas fa-shopping-bag"></i> Start Shopping
        </a>
    </div>
    
    <%
        }
    %>
    
    <!-- Back Button -->
    <% if(orders != null && !orders.isEmpty()) { %>
    <div class="back-section">
        <a href="LoginPage.jsp" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Shopping
        </a>
    </div>
    <% } %>
</div>

</body>
</html>