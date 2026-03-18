<%@page import="com.TreckTrack.Dao.ShowMyOrderDAO"%>
<%@page import="com.TreckTrack.bin.Product"%>
<%@page import="com.TreckTrack.bin.Order"%>
<%@page import="java.util.ArrayList"%>


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<!DOCTYPE html>


<html>
<head>
    <title>All Orders - Admin Dashboard</title>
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
        
        .orders-count {
            color: #ccc;
            font-size: 1.2em;
            background: #262632;
            padding: 8px 20px;
            border-radius: 20px;
            display: inline-block;
            margin-top: 10px;
        }
        
        /* Orders Table Container */
        .orders-container {
            background: #262632;
            border-radius: 15px;
            padding: 30px;
            border: 1px solid #33333d;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            overflow-x: auto;
            margin-bottom: 50px;
        }
        
        /* Modern Table Styling */
        .orders-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            min-width: 1000px;
        }
        
        .orders-table thead {
            background: linear-gradient(135deg, #2d2d39, #3a3a4a);
        }
        
        .orders-table th {
            padding: 18px 15px;
            text-align: left;
            font-weight: 600;
            font-size: 0.95em;
            color: #4CAF50;
            border-bottom: 2px solid #4CAF50;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .orders-table tbody tr {
            background: #1c1c24;
            transition: all 0.3s ease;
            border-bottom: 1px solid #33333d;
        }
        
        .orders-table tbody tr:nth-child(even) {
            background: #22222c;
        }
        
        .orders-table tbody tr:hover {
            background: #2d2d39;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }
        
        .orders-table td {
            padding: 16px 15px;
            border-bottom: 1px solid #33333d;
            color: #ddd;
            font-size: 0.95em;
        }
        
        /* Status Badges */
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: 600;
            display: inline-block;
            text-align: center;
            min-width: 100px;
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
        
        .status-shipped {
            background: rgba(33, 150, 243, 0.2);
            color: #2196F3;
            border: 1px solid #2196F3;
        }
        
        .status-cancelled {
            background: rgba(158, 158, 158, 0.2);
            color: #9E9E9E;
            border: 1px solid #9E9E9E;
        }
        
        /* Product Image */
        .product-image {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 8px;
            border: 2px solid #33333d;
            transition: all 0.3s ease;
        }
        
        .product-image:hover {
            transform: scale(1.1);
            border-color: #4CAF50;
            box-shadow: 0 0 15px rgba(76, 175, 80, 0.3);
        }
        
        /* Customer Info */
        .customer-name {
            color: #fff;
            font-weight: 600;
            margin-bottom: 4px;
        }
        
        .customer-address {
            color: #aaa;
            font-size: 0.85em;
            line-height: 1.4;
            max-width: 200px;
        }
        
        /* Order Info */
        .order-id {
            color: #4CAF50;
            font-weight: 600;
            font-size: 1.1em;
        }
        
        .order-date {
            color: #aaa;
            font-size: 0.9em;
        }
        
        .total-amount {
            color: #fff;
            font-weight: 700;
            font-size: 1.1em;
        }
        
        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 40px;
            background: #262632;
            border-radius: 15px;
            margin: 50px 0;
            border: 1px solid #33333d;
        }
        
        .empty-state i {
            font-size: 5em;
            color: #4CAF50;
            margin-bottom: 20px;
        }
        
        .empty-state h2 {
            color: #fff;
            margin-bottom: 20px;
            font-size: 2.5em;
            font-weight: 600;
        }
        
        .empty-state p {
            color: #aaa;
            margin-bottom: 30px;
            font-size: 1.2em;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.6;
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
        
        /* Table Actions */
        .table-actions {
            display: flex;
            gap: 10px;
        }
        
        .action-btn {
            padding: 6px 12px;
            background: #33333d;
            color: #fff;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.85em;
            transition: all 0.3s ease;
        }
        
        .action-btn:hover {
            background: #4CAF50;
            color: #000;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .dashboard {
                padding: 20px;
            }
            
            .orders-container {
                padding: 20px;
            }
            
            .orders-table {
                font-size: 0.9em;
            }
            
            .orders-table th,
            .orders-table td {
                padding: 12px 8px;
            }
            
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .header-left {
                justify-content: center;
            }
        }
        
        @media (max-width: 480px) {
            .page-title {
                font-size: 2em;
            }
            
            .empty-state h2 {
                font-size: 2em;
            }
            
            .admin-header {
                padding: 20px;
            }
            
            .orders-table {
                font-size: 0.85em;
            }
        }
        
        /* Scrollbar Styling */
        .orders-container::-webkit-scrollbar {
            height: 8px;
        }
        
        .orders-container::-webkit-scrollbar-track {
            background: #1c1c24;
            border-radius: 4px;
        }
        
        .orders-container::-webkit-scrollbar-thumb {
            background: #4CAF50;
            border-radius: 4px;
        }
        
        .orders-container::-webkit-scrollbar-thumb:hover {
            background: #43a047;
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



<div class="dashboard">
    <!-- Admin Header -->
    <div class="admin-header">
        <div class="header-content">
            <div class="header-left">
                <div class="admin-icon">
                    <i class="fas fa-chart-line"></i>
                </div>
                <div class="header-text">
                    <h1>Admin Dashboard</h1>
                    <p>Manage all customer orders</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Page Header -->
    <div class="page-header">
        <div class="page-title">
            <i class="fas fa-shopping-bag"></i> All Orders
        </div>
        <%
            ArrayList<Order> allorder = (ArrayList<Order>) session.getAttribute("allorder");
            if(allorder != null && !allorder.isEmpty()) {
            	
        %>
        <div class="orders-count">
            <%= allorder.size() %> order<%= allorder.size() > 1 ? "s" : "" %> found
        </div>
        
        <% } %>
        
       <div class="Orderrow">
    		<a href="ShowAllOrderServlet" class="order-filter-btn">Pending Orders</a>
    		<a href="ShowOrderCompleted" class="order-filter-btn">Completed Orders</a>
    		<a href="ShowAllCancelledOrder" class="order-filter-btn">Cancelled Orders</a>
		</div>
    </div>

    <%
        if(allorder != null && !allorder.isEmpty()){
    %>
    
    <!-- Orders Table -->
    <div class="orders-container">
        <table class="orders-table">
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Customer Details</th>
                    <th>Order Date</th>
                    <th>Quantity </th>
                    <th>Total Amount</th>
                    <th>Status</th>
                    <th>Delivery Status</th>
                    <th>Product Image</th>
                    <th>Product Name</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for(Order o : allorder){
                        String statusClass = "status-pending";
                        String status = o.getStatus();
                        if(status != null) {
                            status = status.toLowerCase();
                            if(status.contains("delivered") || status.contains("completed")) {
                                statusClass = "status-delivered";
                            } else if(status.contains("processing")) {
                                statusClass = "status-processing";
                            } else if(status.contains("shipped")) {
                                statusClass = "status-shipped";
                            } else if(status.contains("cancelled")) {
                                statusClass = "status-cancelled";
                            } else if(status.contains("pending")) {
                                statusClass = "status-pending";
                            }
                        }
                %>
                
                 <%
                    for(Product p : o.getProducts()) {
                           
                %>
                <tr>
                    <td>
                        <div class="order-id">#<%= o.getId() %></div>
                    </td>
                    <td>
                        <div class="customer-name"><%= o.getFullName() %></div>
                        <div class="customer-address"><%= o.getAddress() %></div>
                    </td>
                    <td>
                        <div class="order-date">
                            <i class="far fa-calendar-alt"></i> <%= o.getOrderDate() %>
                        </div>
                    </td>
                    <td>
                        <div class="order-date">
                            <i class="fa-solid fa-layer-group"></i></i> <%= p.getQuantity() %>
                        </div>
                    </td>
                    <td>
                        <div class="total-amount">₹<%= String.format("%.2f", o.getTotalAmount()) %></div>
                    </td>
                    <td>
                        <span class="status-badge <%= statusClass %>">
                            <%= o.getStatus() %>
                        </span>
                    </td>
                    
                    <td>
    <span class="status-badge status-pending">
    
        <form action="DeliveryOTPServlet" method="post" style="margin: 0;">
            <button type="submit" style="
                background: none;
                border: none;
                color: inherit;
                font-weight: inherit;
                font-size: inherit;
                cursor: pointer;
                padding: 0;
            ">
                Deliver Order
            </button>
            <input type="hidden" name="orderId" value="<%= o.getId() %>">
            <input type="hidden" name="prodname" value="<%= p.getName() %>">
        </form>
    </span>
</td>

                    
                    <td>
                        <img src="<%= request.getContextPath() %>/images/<%= p.getImage() %>" 
     alt="Product Image"  
     class="product-image" 
     onerror="this.src='<%= request.getContextPath() %>/images/placeholder.jpg';">
                        </td>
                    
                    <td>
                       <span class="status-badge <%= statusClass %>">
                            <%= p.getName() %>
                        </span>
                </tr>
             
                <%} %>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>
    
    <%
        } else {
    %>
    
    <!-- Empty State -->
    <div class="empty-state">
        <i class="fas fa-box-open"></i>
        <h2>No Orders Found</h2>
        <p>There are no orders in the system at the moment.</p>
    </div>
    
    <%
        }
    
    %>
    
    <!-- Back Button -->
    <div class="back-section">
        <a href="GetUserCount"  class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>
</div>

</body>
</html>