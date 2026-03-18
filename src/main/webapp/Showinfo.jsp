<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.TreckTrack.bin.Trekker" %>

<!DOCTYPE html>
<html>
<head>
    <title>ShopEase | Profile</title>
    <style>
        body {
            margin: 0;
            padding: 20px;
            font-family: Arial, sans-serif;
            background: #f5f5f5;
        }
        
        .profile-container {
            max-width: 800px;
            margin: 30px auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .profile-header {
            background: #4CAF50;
            color: white;
            padding: 25px;
            text-align: center;
        }
        
        .profile-image {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            border: 4px solid white;
            margin-bottom: 15px;
            object-fit: cover;
        }
        
        .profile-name {
            font-size: 24px;
            font-weight: bold;
            margin: 5px 0;
        }
        
        .profile-email {
            font-size: 16px;
            opacity: 0.9;
        }
        
        .profile-content {
            padding: 30px;
        }
        
        .info-section {
            margin-bottom: 30px;
        }
        
        .section-title {
            font-size: 18px;
            font-weight: bold;
            color: #333;
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 2px solid #4CAF50;
        }
        
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 15px;
        }
        
        .info-item {
            padding: 12px;
            background: #f9f9f9;
            border-radius: 6px;
            border-left: 4px solid #4CAF50;
        }
        
        .info-label {
            font-size: 12px;
            color: #666;
            text-transform: uppercase;
            font-weight: bold;
            margin-bottom: 5px;
        }
        
        .info-value {
            font-size: 16px;
            color: #333;
        }
        
        .action-buttons {
            display: flex;
            gap: 10px;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }
        
        .btn {
            padding: 10px 20px;
            border-radius: 5px;
            border: none;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
        }
        
        .btn-edit {
            background: #4CAF50;
            color: white;
        }
        
        .btn-back {
            background: #f0f0f0;
            color: #333;
            border: 1px solid #ddd;
        }
        
        .empty-state {
            text-align: center;
            padding: 50px;
            color: #666;
        }
        
        @media (max-width: 600px) {
            body {
                padding: 10px;
            }
            
            .profile-container {
                margin: 10px auto;
            }
            
            .info-grid {
                grid-template-columns: 1fr;
            }
            
            .action-buttons {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>

<%
ArrayList<Trekker> trekkerList = (ArrayList<Trekker>) request.getAttribute("loggeduser");
if (trekkerList != null && !trekkerList.isEmpty()) {
    Trekker t = trekkerList.get(0);
%>

<div class="profile-container">
    <!-- Header -->
    <div class="profile-header">
        <img src="<%= request.getContextPath() %>/images/<%= t.getImg() != null ? t.getImg() : "default.png" %>" 
             alt="Profile" class="profile-image">
        <h1 class="profile-name"><%= t.getName() %></h1>
        <div class="profile-email"><%= t.getEmail() %></div>
    </div>
    
    <!-- Content -->
    <div class="profile-content">
        <!-- Personal Information -->
        <div class="info-section">
            <h2 class="section-title">Personal Information</h2>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Full Name</div>
                    <div class="info-value"><%= t.getName() %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">Email Address</div>
                    <div class="info-value"><%= t.getEmail() %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">Contact Number</div>
                    <div class="info-value"><%= t.getContact() %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">City</div>
                    <div class="info-value"><%= t.getCity() %></div>
                </div>
            </div>
        </div>
        
        <!-- Address Information -->
        <div class="info-section">
            <h2 class="section-title">Address Details</h2>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Address</div>
                    <div class="info-value"><%= t.getAddress() %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">Aadhar Number</div>
                    <div class="info-value"><%= t.getAdhar() %></div>
                </div>
            </div>
        </div>
        
        <!-- Action Buttons -->
        <div class="action-buttons">
            <form action="UpdateServlet" method="get" style="display: inline;">
                <input type="hidden" name="id" value="<%= t.getId() %>">
                <button type="submit" class="btn btn-edit">
                    ✏️ Edit Profile
                </button>
            </form>
           <a href="LoginPage.jsp">
           	 <button class="btn btn-back">
                ← Back to Dashboard
            </button>
           </a>
        </div>
    </div>
</div>

<%
} else {
%>

<div class="profile-container">
    <div class="empty-state">
        <h2>Profile Not Found</h2>
        <p>Unable to load user information.</p>
       <a href="LoginPage.jsp">
       	 <button class="btn btn-back">
            ← Back to Dashboard
        </button>
       </a>
    </div>
</div>

<%
}
%>

</body>
</html>