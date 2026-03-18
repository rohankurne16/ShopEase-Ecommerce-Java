<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="com.TreckTrack.adminDAO.ShowAllDAO" %>
<%@ page import="com.TreckTrack.bin.Trekker" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin | All Customers - ShopEase</title>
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
        
        .customers-count {
            color: #ccc;
            font-size: 1.2em;
            background: #262632;
            padding: 8px 20px;
            border-radius: 20px;
            display: inline-block;
            margin-top: 10px;
        }
        
        /* Table Container */
        .table-container {
            background: #262632;
            border-radius: 15px;
            padding: 30px;
            border: 1px solid #33333d;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            overflow-x: auto;
            margin-bottom: 50px;
        }
        
        /* Table Styling */
        .customers-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1200px;
        }
        
        .customers-table thead {
            background: #2d2d39;
        }
        
        .customers-table th {
            padding: 16px 15px;
            text-align: center;
            font-weight: 600;
            color: #4CAF50;
            border-bottom: 2px solid #4CAF50;
            font-size: 0.95em;
        }
        
        .customers-table tbody tr {
            border-bottom: 1px solid #33333d;
            transition: background 0.3s ease;
        }
        
        .customers-table tbody tr:nth-child(even) {
            background: #22222c;
        }
        
        .customers-table tbody tr:hover {
            background: #2d2d39;
        }
        
        .customers-table td {
            padding: 14px 15px;
            text-align: center;
            color: #ddd;
            font-size: 0.95em;
        }
        
        /* Profile Image */
        .profile-img {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #4CAF50;
        }
        
        /* Delete Button */
        .delete-btn {
            padding: 8px 16px;
            background: #e74c3c;
            color: #fff;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
            font-size: 0.9em;
        }
        
        .delete-btn:hover {
            background: #c0392b;
            transform: scale(1.05);
        }
        
        /* Contact & Email Styling */
        .contact-info {
            color: #4CAF50;
            font-weight: 500;
        }
        
        .email-info {
            color: #aaa;
            font-size: 0.9em;
            word-break: break-all;
            max-width: 200px;
            margin: 0 auto;
        }
        
        /* Action Buttons */
        .action-btns {
            display: flex;
            gap: 8px;
            justify-content: center;
        }
        
        .view-btn {
            padding: 8px 16px;
            background: #4CAF50;
            color: #000;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
            font-size: 0.9em;
            text-decoration: none;
            display: inline-block;
        }
        
        .view-btn:hover {
            background: #43a047;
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
        
        .empty-state h3 {
            color: #fff;
            margin-bottom: 20px;
            font-size: 2em;
            font-weight: 600;
        }
        
        .empty-state p {
            color: #aaa;
            margin-bottom: 30px;
            font-size: 1.2em;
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
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .dashboard {
                padding: 20px;
            }
            
            .table-container {
                padding: 20px;
            }
            
            .customers-table {
                font-size: 0.9em;
            }
            
            .customers-table th,
            .customers-table td {
                padding: 12px 8px;
            }
            
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .header-left {
                justify-content: center;
            }
            
            .action-btns {
                flex-direction: column;
            }
        }
        
        @media (max-width: 480px) {
            .page-title {
                font-size: 2em;
            }
            
            .empty-state h3 {
                font-size: 1.8em;
            }
            
            .admin-header {
                padding: 20px;
            }
        }
        
        /* Scrollbar Styling */
        .table-container::-webkit-scrollbar {
            height: 8px;
        }
        
        .table-container::-webkit-scrollbar-track {
            background: #1c1c24;
            border-radius: 4px;
        }
        
        .table-container::-webkit-scrollbar-thumb {
            background: #4CAF50;
            border-radius: 4px;
        }
        
        .table-container::-webkit-scrollbar-thumb:hover {
            background: #43a047;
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
                    <i class="fas fa-user-shield"></i>
                </div>
                <div class="header-text">
                    <h1>Admin Dashboard</h1>
                    <p>Manage all registered customers</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Page Header -->
    <div class="page-header">
        <div class="page-title">
            <i class="fas fa-users"></i> All Customers
        </div>
        <%
            ShowAllDAO dao = new ShowAllDAO();
            ArrayList<Trekker> list = dao.showall();
            if(list != null && !list.isEmpty()) {
        %>
        <div class="customers-count">
            Total: <%= list.size() %> customer<%= list.size() > 1 ? "s" : "" %>
        </div>
        <% } %>
    </div>

    <%
        if(list != null && !list.isEmpty()) {
    %>
    
    <!-- Customers Table -->
    <div class="table-container">
        <table class="customers-table">
            <thead>
                <tr>
                   
                    <th>Name</th>
                    <th>City</th>
                    <th>Address</th>
                   
                    <th>Contact</th>
                    <th>Email</th>  
                   
                    <th>Image</th> 
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for (Trekker t : list) {
                %>
                <tr>
                   
                    <td><strong><%= t.getName() %></strong></td>
                    <td><%= t.getCity() %></td>
                    <td><%= t.getAddress() %></td>
                   
                    <td class="contact-info"><%= t.getContact() %></td>
                    <td class="email-info"><%= t.getEmail() %></td>
                  
                    <td>
                        <img src="<%= request.getContextPath() %>/images/<%= t.getImg()%>"
                             class="profile-img"
                             onerror="this.src='<%= request.getContextPath() %>/images/placeholder.jpg';"
                             alt="Profile">
                    </td>
                    <td>
                        <div class="action-btns">
                           <a href="ShowUserHistoryServlet?trekker_id=<%= t.getId() %>" name="trekker_id" class="view-btn">
    							<i class="fas fa-eye"></i> View
							</a>

                            <form action="DeleteServlet" method="post"
                                  onsubmit="return confirm('Delete customer #<%= t.getId() %>?');">
                                <input type="hidden" name="id" value="<%= t.getId() %>">
                                <button type="submit" class="delete-btn">
                                    <i class="fas fa-trash-alt"></i>
                                </button>
                            </form>
                        </div>
                    </td>
                </tr>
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
        <i class="fas fa-users-slash"></i>
        <h3>No Customers Found</h3>
        <p>There are no registered customers in the system.</p>
        <a href="GetUserCount" class="back-btn">
            <i class="fas fa-arrow-left"></i> Return to Dashboard
        </a>
    </div>
    
    <%
        }
    %>
    
    <!-- Back Button -->
    <div class="back-section">
        <a href="GetUserCount" class="back-btn">
            <i class="fas fa-tachometer-alt"></i> Admin Dashboard
        </a>
    </div>
</div>

</body>
</html>