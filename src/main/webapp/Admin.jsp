	
	<%@page import="com.TreckTrack.bin.Drevenue"%>
<%@page import="com.TreckTrack.bin.Product"%>
	<%@page import="com.TreckTrack.bin.Order"%>
	<%@page import="java.util.ArrayList"%>
	<%@page import="java.sql.Date"%>
	<%@ page language="java" contentType="text/html; charset=UTF-8"
	    pageEncoding="UTF-8"%>
	<!DOCTYPE html>
	<html>
	<head>
	<title>Trek Track | Admin Dashboard</title>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
	<style>
	    :root {
	        --primary: #4CAF50;
	        --primary-dark: #43a047;
	        --secondary: #2196F3;
	        --danger: #f44336;
	        --warning: #ff9800;
	        --dark-bg: #1c1c24;
	        --card-bg: #2d2d39;
	        --text-light: #fff;
	        --text-gray: #ccc;
	        --border-color: #3a3a48;
	    }
	
	    * {
	        margin: 0;
	        padding: 0;
	        box-sizing: border-box;
	    }
	
	    body {
	        font-family: 'Segoe UI', Arial, sans-serif;
	        background: var(--dark-bg);
	        color: var(--text-light);
	        min-height: 100vh;
	    }
	
	    /* Sidebar */
	    .sidebar {
	        width: 250px;
	        background: var(--card-bg);
	        position: fixed;
	        height: 100vh;
	        padding: 20px 0;
	        transition: all 0.3s;
	        z-index: 1000;
	    }
	
	    .logo {
	        text-align: center;
	        padding: 20px;
	        border-bottom: 1px solid var(--border-color);
	        margin-bottom: 20px;
	    }
	
	    .logo h2 {
	        color: var(--primary);
	        font-size: 24px;
	    }
	
	    .logo span {
	        color: var(--text-light);
	    }
	
	    .nav-menu {
	        list-style: none;
	        padding: 0 15px;
	    }
	
	    .nav-menu li {
	        margin-bottom: 5px;
	    }
	
	    .nav-menu a {
	        display: flex;
	        align-items: center;
	        padding: 15px;
	        color: var(--text-gray);
	        text-decoration: none;
	        border-radius: 8px;
	        transition: all 0.3s;
	    }
	
	    .nav-menu a:hover {
	        background: rgba(76, 175, 80, 0.1);
	        color: var(--primary);
	    }
	
	    .nav-menu a.active {
	        background: var(--primary);
	        color: white;
	    }
	
	    .nav-menu i {
	        margin-right: 12px;
	        font-size: 18px;
	        width: 24px;
	        text-align: center;
	    }
	
	    /* Main Content */
	    .main-content {
	        margin-left: 250px;
	        padding: 20px;
	    }
	
	    /* Top Bar */
	    .top-bar {
	        background: var(--card-bg);
	        padding: 15px 25px;
	        border-radius: 12px;
	        margin-bottom: 30px;
	        display: flex;
	        justify-content: space-between;
	        align-items: center;
	        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
	    }
	
	    .welcome h1 {
	        font-size: 24px;
	        margin-bottom: 5px;
	    }
	
	    .welcome p {
	        color: var(--text-gray);
	        font-size: 14px;
	    }
	
	    .user-actions {
	        display: flex;
	        align-items: center;
	        gap: 15px;
	    }
	
	    .notification {
	        position: relative;
	        cursor: pointer;
	        font-size: 20px;
	        color: var(--text-gray);
	    }
	
	    .notification-badge {
	        position: absolute;
	        top: -5px;
	        right: -5px;
	        background: var(--danger);
	        color: white;
	        font-size: 12px;
	        padding: 2px 6px;
	        border-radius: 50%;
	    }
	
	    .logout-btn {
	        background: var(--danger);
	        color: white;
	        border: none;
	        padding: 10px 20px;
	        border-radius: 6px;
	        cursor: pointer;
	        display: flex;
	        align-items: center;
	        gap: 8px;
	        transition: 0.3s;
	    }
	
	    .logout-btn:hover {
	        background: #d32f2f;
	    }
	
	    /* Stats Cards */
	    .stats-grid {
	        display: flex;
	        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
	        gap: 25px;
	        margin-bottom: 30px;
	    }
	
	    .stat-card {
	        background: var(--card-bg);
	        padding: 25px;
	        border-radius: 12px;
	        display: flex;
	        align-items: center;
	        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
	        transition: transform 0.3s;
	        
	    }
	
	    .stat-card:hover {
	        transform: translateY(-5px);
	    }
	
	    .stat-icon {
	        width: 60px;
	        height: 60px;
	        border-radius: 50%;
	        display: flex;
	        align-items: center;
	        justify-content: center;
	        margin-right: 20px;
	        font-size: 24px;
	    }
	
	    .users .stat-icon { background: rgba(33, 150, 243, 0.2); color: var(--secondary); }
	    .products .stat-icon { background: rgba(76, 175, 80, 0.2); color: var(--primary); }
	    .orders .stat-icon { background: rgba(255, 152, 0, 0.2); color: var(--warning); }
	    .revenue .stat-icon { background: rgba(156, 39, 176, 0.2); color: #9c27b0; }
	
	    .stat-info h3 {
	        font-size: 28px;
	        margin-bottom: 5px;
	    }
	
	    .stat-info p {
	        color: var(--text-gray);
	        font-size: 14px;
	    }
	
	    .stat-change {
	        font-size: 12px;
	        margin-top: 5px;
	    }
	
	    .positive { color: #4CAF50; }
	    .negative { color: #f44336; }
	
	    /* Quick Actions */
	    .section-title {
	        font-size: 20px;
	        margin: 30px 0 20px;
	        color: var(--text-light);
	        padding-bottom: 10px;
	        border-bottom: 2px solid var(--border-color);
	    }
	
	    .quick-actions {
	        display: grid;
	        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
	        gap: 20px;
	        margin-bottom: 40px;
	    }
	
	    .action-btn {
	        background: var(--card-bg);
	        border: 2px solid var(--border-color);
	        padding: 20px;
	        border-radius: 12px;
	        text-align: center;
	        cursor: pointer;
	        transition: all 0.3s;
	        display: flex;
	        flex-direction: column;
	        align-items: center;
	        gap: 10px;
	        text-decoration: none;
	        color: var(--text-light);
	    }
	
	    .action-btn:hover {
	        border-color: var(--primary);
	        transform: translateY(-3px);
	        box-shadow: 0 8px 20px rgba(76, 175, 80, 0.2);
	    }
	
	    .action-btn i {
	        font-size: 28px;
	        color: var(--primary);
	    }
	
	    .action-btn span {
	        font-size: 14px;
	    }
	
	    /* Recent Orders Table */
	    .recent-orders {
	        background: var(--card-bg);
	        border-radius: 12px;
	        padding: 25px;
	        margin-bottom: 30px;
	    }
	
	    .table-header {
	        display: flex;
	        justify-content: space-between;
	        align-items: center;
	        margin-bottom: 20px;
	    }
	
	    table {
	        width: 100%;
	        border-collapse: collapse;
	    }
	
	    th {
	        text-align: left;
	        padding: 15px;
	        border-bottom: 2px solid var(--border-color);
	        color: var(--text-gray);
	        font-weight: 500;
	    }
	
	    td {
	        padding: 15px;
	        border-bottom: 1px solid var(--border-color);
	    }
	
	    .status {
	        padding: 5px 12px;
	        border-radius: 20px;
	        font-size: 12px;
	        font-weight: 500;
	    }
	
	    .pending { background: #fff3cd; color: #856404; }
	    .processing { background: #d1ecf1; color: #0c5460; }
	    .completed { background: #d4edda; color: #155724; }
	    .cancelled { background: #f8d7da; color: #721c24; }
	
	    /* Charts Section */
	    .charts-grid {
	        display: grid;
	        grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
	        gap: 25px;
	        margin-bottom: 30px;
	    }
	
	    .chart-container {
	        background: var(--card-bg);
	        border-radius: 12px;
	        padding: 25px;
	    }
	
	    .chart-header {
	        display: flex;
	        justify-content: space-between;
	        align-items: center;
	        margin-bottom: 20px;
	    }
	
	    .chart-header h3 {
	        font-size: 18px;
	    }
	
	    /* Footer */
	    .footer {
	        text-align: center;
	        padding: 20px;
	        color: var(--text-gray);
	        font-size: 14px;
	        border-top: 1px solid var(--border-color);
	        margin-top: 40px;
	    }
	
	    /* Responsive */
	    @media (max-width: 992px) {
	        .sidebar {
	            width: 70px;
	        }
	        
	        .sidebar .logo h2 span,
	        .sidebar .nav-menu a span {
	            display: none;
	        }
	        
	        .sidebar .nav-menu a {
	            justify-content: center;
	            padding: 15px 0;
	        }
	        
	        .sidebar .nav-menu i {
	            margin-right: 0;
	            font-size: 20px;
	        }
	        
	        .main-content {
	            margin-left: 70px;
	        }
	    }
	
	    @media (max-width: 768px) {
	        .charts-grid {
	            grid-template-columns: 1fr;
	        }
	        
	        .stats-grid {
	            grid-template-columns: 1fr;
	        }
	        
	        .top-bar {
	            flex-direction: column;
	            gap: 15px;
	            text-align: center;
	        }
	    }
	
	    /* Dark mode adjustments */
	    .date-filter {
	        background: var(--dark-bg);
	        border: 1px solid var(--border-color);
	        color: var(--text-light);
	        padding: 8px 15px;
	        border-radius: 6px;
	        cursor: pointer;
	    }
	
	    .view-all {
	        color: var(--primary);
	        text-decoration: none;
	        font-size: 14px;
	        display: inline-flex;
	        align-items: center;
	        gap: 5px;
	    }
	
	    .view-all:hover {
	        text-decoration: underline;
	    }
	</style>
	</head>
	<body>
	
	<!-- Sidebar -->
	<div class="sidebar">
	    <div class="logo">
	        <h2>SHOP<span>EASE</span></h2>
	        <p style="color: var(--text-gray); font-size: 12px; margin-top: 5px;">Admin Panel</p>
	    </div>
	    
	    <ul class="nav-menu">
	        <li><a href="#" class="active"><i class="fas fa-home"></i> <span>Dashboard</span></a></li>
	        <li><a href="ShowAllServlet"><i class="fas fa-users"></i> <span>Customers</span></a></li>
	        <li><a href="ShowAllProductsServlet"><i class="fas fa-box"></i> <span>Products</span></a></li>
	        <li><a href="ShowAllOrderServlet"><i class="fas fa-shopping-cart"></i> <span>Orders</span></a></li>
	       
	       
	        <li><a href="ShowLogs"><i class="fas fa-history"></i> <span>Activity Logs</span></a></li>
	       
	    </ul>
	</div>
	
	<!-- Main Content -->
	<div class="main-content">
	    <!-- Top Bar -->
	    <div class="top-bar">
	        <div class="welcome">
	            <h1>Welcome, Admin</h1>
	           
	        </div>
	        
	        <div class="user-actions">
	            <div class="notification">
	                
	               
	            </div>
	            <button class="logout-btn" onclick="window.location.href='LogoutServlet'">
	                <i class="fas fa-sign-out-alt"></i> Logout
	            </button>
	        </div>
	    </div>
	
	    <!-- Stats Cards -->
	    <div class="stats-grid">
	        <div class="stat-card users">
	            <div class="stat-icon">
	                <i class="fas fa-users"></i>
	            </div>
	            <div class="stat-info">
	    			<div style="font-size:32px; font-weight:bold; color:#4CAF50;">
	        			<%= request.getAttribute("totalUsers") %>
	    			</div>
	    			<p>Total Customers</p>
	    		<div class="stat-change positive">
	        	
	    		</div>
	</div>
	
	        </div>
	        
	        <div class="stat-card products">
	            <div class="stat-icon">
	                <i class="fas fa-box-open"></i>
	            </div>
	            <div class="stat-info">
	                <div style="font-size:32px; font-weight:bold; color:#4CAF50;">
	        			<%= request.getAttribute("prodcount") %>
	    			</div>
	                <p>Total Products</p>
	                <div class="stat-change positive">
	                  
	                </div>
	            </div>
	        </div>
	        
	        
	
	       
	        
	        <div class="stat-card orders">
	            <div class="stat-icon">
	                <i class="fas fa-shopping-cart"></i>
	            </div>
	            <div class="stat-info">
	               <div style="font-size:32px; font-weight:bold; color:#4CAF50;">
	        			<%= request.getAttribute("ordercount") %>
	    			</div>
	                <p>Pending Orders</p>
	               
	            </div>
	        </div>
	        
	        <div class="stat-card revenue">
	            <div class="stat-icon">
	                <i class="fa-solid fa-ban"></i>
	             </div>
	            <div class="stat-info">
	                <div style="font-size:32px; font-weight:bold; color:#4CAF50;">
	        			<%= request.getAttribute("cancount") %>
	    			</div>
	                <p>Cancelled Orders</p>
	            </div>
	        </div>
	        
	        <div class="stat-card revenue">
	            <div class="stat-icon">
	               <i class="fa-regular fa-circle-check"></i>
	             </div>
	            <div class="stat-info">
	                <div style="font-size:32px; font-weight:bold; color:#4CAF50;">
	        			<%= request.getAttribute("delcount") %>
	    			</div>
	                <p>Completed Orders</p>
	            </div>
	        </div>
	    </div>
	
	    <!-- Quick Actions -->
	    <h2 class="section-title">Quick Actions</h2>
	    <div class="quick-actions">
	        <a href="addproducts.jsp" class="action-btn">
	            <i class="fas fa-plus-circle"></i>
	            <span>Add New Product</span>
	        </a>
	        
	        <a href="ExportOrdersCSV" class="action-btn">
	           <i class="fa-regular fa-file-pdf"></i>
	            <span>Generate Report</span>
	        </a>
	        
	        <a  class="action-btn">
	        <h3>Total Revenue: ₹<%= session.getAttribute("totalRevenue") %></h3>

	        </a>
	        
	        <a  class="action-btn">
	        <h3><%
ArrayList<Drevenue> drlist =
    (ArrayList<Drevenue>) session.getAttribute("dailyrevenue");

if (drlist == null || drlist.isEmpty()) {
%>
    <p style="color:#ccc;">No daily revenue data</p>
<%
} else {
    for (Drevenue d : drlist) {
%>
        <p>Todays Revenue : ₹<%= d.getRevenue() %></p>
<%
    }
}
%>

</h3>

	        </a>
	        
	      
	        
	    </div>
	    
	    	<%
ArrayList<Order> allorder =
    (ArrayList<Order>) session.getAttribute("allorder");
%>
	    		
	
	    <!-- Recent Orders -->
	  <div class="recent-orders">
    <div class="table-header">
        <h2 class="section-title" style="border:none;margin:0;">Recent Orders</h2>
    </div>

    <table>
        <thead>
            <tr>
                <th>Order ID</th>
                <th>Product</th>
                <th>Customer</th>
                <th>Date</th>
                <th> Quantity</th>
                <th>Amount</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>

<%
if (allorder == null || allorder.isEmpty()) {
%>
            <tr>
                <td colspan="6" style="text-align:center;color:#ccc;">
                    No orders available
                </td>
            </tr>
<%
} else {
    for (Order o : allorder) {
        if (o.getProducts() != null) {
            for (Product p : o.getProducts()) {
%>
            <tr>
                <td><%= o.getId() %></td>
                <td><%= p.getName() %></td>
                <td><%= o.getFullName() %></td>
                <td><%= o.getOrderDate() %></td>
                 <td>x <%= p.getQuantity() %> </td>
                <td>₹ <%= o.getTotalAmount() %></td>
               
                <td>
                    <span class="status processing">
                        <%= o.getStatus() %>
                    </span>
                </td>
            </tr>
<%
            }
        }
    }
}
%>

        </tbody>
    </table>

    <div style="text-align:center;margin-top:20px;">
        <a href="ShowAllOrderServlet" class="view-all">
            View All Orders <i class="fas fa-arrow-right"></i>
        </a>
    </div>
</div>


	
	 
	<script>
	    // Simple notification click handler
	    document.querySelector('.notification').addEventListener('click', function() {
	        alert('You have 3 new notifications:\n1. New order received\n2. Low stock alert\n3. System backup completed');
	    });
	
	    // Update current time every minute
	    function updateTime() {
	        const now = new Date();
	        const options = { 
	            weekday: 'long', 
	            year: 'numeric', 
	            month: 'long', 
	            day: 'numeric',
	            hour: '2-digit',
	            minute: '2-digit'
	        };
	        const timeElement = document.querySelector('.welcome p');
	        if(timeElement) {
	            timeElement.innerHTML = `Today is ${now.toLocaleDateString('en-US', options)}`;
	        }
	    }
	
	    // Update time on load and every minute
	    updateTime();
	    setInterval(updateTime, 60000);
	
	    // Add active class to clicked nav items
	    document.querySelectorAll('.nav-menu a').forEach(link => {
	        link.addEventListener('click', function(e) {
	            if(this.getAttribute('href') !== '#') {
	                document.querySelectorAll('.nav-menu a').forEach(item => item.classList.remove('active'));
	                this.classList.add('active');
	            }
	        });
	    });
	</script>
	
	</body>
	</html>