<%@page import="com.TreckTrack.bin.Trekker"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page buffer="16kb" %>
<% 
Trekker loggeduser = (Trekker) session.getAttribute("loggeduser");
if (loggeduser == null) {
    response.sendRedirect("Login.jsp");
    return;
}
%>

<title>ShopEase</title>
	
	<style>
	
	.navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;  /* vertical centering */
    height: 90px;         /* fixed height for all pages */
    padding: 0 20px;      /* horizontal padding only */
    background: #2d2d39;
    box-shadow: 0 5px 20px rgba(0,0,0,0.5);
    position: relative;
    z-index: 1002;
    font-size: 22px;      /* make text fit within height */
}

.left-nav h2 {
    margin: 0;
    font-size: 28px;      /* smaller font so navbar height stays 60px */
}

.hello h2 {
    margin: 0;
    font-size: 20px;
}
    
    .nav-profile {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        overflow: hidden;
        cursor: pointer;
        border: 2px solid #4CAF50;
    }

    .nav-profile img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        display: block;
    }

    .nav-profile span {
        width: 100%;
        height: 100%;
        background: #4CAF50;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: bold;
        color: #000;
    }

    .left-nav {
        display: flex;
        align-items: center;
        gap: 15px; 
    }

    .hamburger {
        cursor: pointer;
        z-index: 1003;
        position: relative;
    }

    .hamburger div {
        width: 28px;
        height: 4px;
        background: #fff;
        margin: 5px 0;
        transition: 0.4s;
    }

    .profile {
        width: 42px;
        height: 42px;
        border-radius: 50%;
        background: #4CAF50;
        display: flex;
        align-items: center;
        justify-content: center;
        text-decoration:none;
        font-weight: bold;
        cursor: pointer;
        color: #000;
    }

    /* Sidebar with close button */
    .sidebar {
        position: fixed;
        top: 0;
        left: -320px;
        width: 300px;
        height: 100vh;
        background: #2d2d39;
        transition: 0.4s;
        box-shadow: 5px 0 20px rgba(0,0,0,0.6);
        z-index: 1001;
        overflow-y: auto;
    }

    /* Hide scrollbar */
    .sidebar::-webkit-scrollbar {
        width: 0px;
        display: none;
    }
    .sidebar {
        -ms-overflow-style: none;
        scrollbar-width: none;
    }

    .sidebar.active {
        left: 0;
    }

    /* Sidebar close button */
    .sidebar-close {
        position: absolute;
        top: 15px;
        right: 15px;
        color: #fff;
        font-size: 28px;
        cursor: pointer;
        width: 30px;
        height: 30px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        transition: all 0.3s;
        z-index: 1002;
    }

    .sidebar-close:hover {
        background: rgba(255,255,255,0.1);
        transform: rotate(90deg);
    }

    /* Sidebar content */
    .sidebar-content {
        padding-top: 60px;
        height: calc(100vh - 60px);
        overflow-y: auto;
    }

    /* Sidebar links/buttons */
    .sidebar form {
        margin: 0;
        padding: 0;
        border: none;
    }
    
    .sidebar button.menu-btn {
        width: 100%;
        padding: 12px 20px;
        background: transparent;
        border: none;
        color: #fff;
        text-decoration: none;
        border-bottom: 1px solid #1c1c24;
        transition: 0.3s;
        font-size: 14px;
        text-align: left;
        cursor: pointer;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .sidebar button.menu-btn:hover {
        background: #4CAF50;
        color: #000;
        padding-left: 25px;
    }

    /* Sidebar action buttons */
    .sidebar button.action-btn {
        width: 100%;
        padding: 12px;
        border: none;
        border-radius: 6px;
        font-weight: bold;
        cursor: pointer;
        transition: all 0.3s;
        font-size: 14px;
        margin-top: 10px;
    }
	
	.sidebar-overlay {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0,0,0,0.5);
        z-index: 1000;
        display: none;
    }

    .sidebar.active + .sidebar-overlay {
        display: block;
    }

    /* Navbar Icons */
    .nav-icon {
        display: flex;
        align-items: center;
        justify-content: center;
        width: 40px;
        height: 40px;
        border-radius: 50%;
        transition: all 0.3s;
        cursor: pointer;
    }

    .nav-icon:hover {
        background: rgba(255, 255, 255, 0.1);
    }

    /* Cart Badge */
    .cart-badge {
        animation: pulse 2s infinite;
    }

    @keyframes pulse {
        0% { transform: scale(1); }
        50% { transform: scale(1.1); }
        100% { transform: scale(1); }
    }

    /* Right sidebar */
    .sidebar2-overlay {
        position: fixed;
        top: 0;
        right: 0;
        width: 100%;
        height: 100%;
        background: rgba(0,0,0,0.6);
        z-index: 999;
        display: none;
    }

    .sidebar2 {
        position: fixed;
        top: 0;
        right: -400px;
        width: 350px;
        height: 100%;
        background: #fff;
        color: #000;
        transition: right 0.4s ease;
        z-index: 1000;
        display: flex;
        flex-direction: column;
        align-items: center;
        padding-top: 40px;
        box-shadow: -5px 0 20px rgba(0,0,0,0.3);
        overflow-y: auto;
    }

    .sidebar2.active {
        right: 0;
    }

    .sidebar2 .close-btn {
        position: absolute;
        top: 15px;
        right: 20px;
        font-size: 25px;
        font-weight: bold;
        cursor: pointer;
        color: #333;
    }

    .sidebar2 img {
        width: 120px;
        height: 120px;
        border-radius: 50%;
        border: 2px solid #ccc;
        object-fit: cover;
        margin-bottom: 15px;
    }

    .sidebar2 .profile-info {
        width: 90%;
        padding: 15px;
        margin-top: 15px;
        background: #f7f7f7;
        border-radius: 12px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.1);
    }

    .sidebar2 .profile-info p {
        font-size: 14px;
        margin: 10px 0;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    
    .hello{
        display: flex;
        flex-direction: row;
        gap:40px;
        justify-content:center;
        align-items: center;
    }
    
    .cart-badge {
    position: absolute;
    top: -6px;
    right: -8px;
    background: #ff4444;
    color: white;
    border-radius: 50%;
    width: 18px;
    height: 18px;
    font-size: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
}
    
	
	
	</style>
	
	
<script>
    function toggleMenu() {
        document.getElementById("sidebar").classList.toggle("active");
    }
    
    function closeSidebar() {
        document.getElementById("sidebar").classList.remove("active");
    }
    
    function closeProfile() {
        document.getElementById("sidebar2").classList.remove("active");
    }
    
    function toggleProfile() {
        document.getElementById("sidebar2").classList.toggle("active");
    }
    
    // Close sidebar when clicking overlay
    document.addEventListener('DOMContentLoaded', function() {
        const overlay = document.getElementById('sidebarOverlay');
        if(overlay) {
            overlay.addEventListener('click', closeSidebar);
        }
    });
    
    // Submit form on profile circle click
    function submitProfileForm() {
        document.getElementById('profileForm').submit();
    }
    
    // Confirm actions
    function confirmAction(message) {
        return confirm(message);
    }
</script>




<!-- Navbar -->
<div class="navbar">
    <div class="left-nav">
        <div class="hamburger" onclick="toggleMenu()">
            <div></div><div></div><div></div>
        </div>
        <h2>ShopEase</h2>
    </div>

    <div class="hello">
        <% String fname = loggeduser.getName();
            String name = fname.trim().split("\\s+")[0];
        %>
        <h2>Welcome <%= name.toUpperCase() %></h2>
        
        
        <% Integer count = (Integer)session.getAttribute("count");
        	if(count==null )count=0;
        
        %>
       <form action="ShowCartServlet" method="get" style="display:inline;">
    <button class="nav-icon" style="background:none;border:none;cursor:pointer;position:relative;">
        🛒
        <% if(count > 0) { %>
        <span class="cart-badge">
            <%= count %>
        </span>
        <% } %>
    </button>
</form>
        
        <!-- Wishlist Icon with Form -->
        <form action="ShowwishlistServlet" method="get" style="display: inline; margin: 0 0 0 10px; padding: 0;">
            
            <input type="hidden" value="<%= loggeduser.getId() %>" name="id">
            <button type="submit" class="nav-icon" style="background: none; border: none; cursor: pointer;">
                <span style="font-size: 24px;">❤️</span>
            </button>
        </form>
        
        <!-- Profile Circle with Form -->
        <form action="ShowPersonalServlet" method="post" id="profileForm" style="display: inline; margin: 0 0 0 15px; padding: 0;">
            <input type="hidden" name="id" value="<%= loggeduser.getId() %>">
            <button type="submit" class="nav-profile" style="width: 35px; height: 35px; border: 2px solid #4CAF50; border-radius: 50%; overflow: hidden; background: none; cursor: pointer; padding: 0;">
                <% if(loggeduser != null && loggeduser.getImg() != null) { %>
                    <img src="<%= request.getContextPath() %>/images/<%= loggeduser.getImg() %>" alt="Profile" style="width: 100%; height: 100%; object-fit: cover;">
                <% } else { %>
                    <span style="font-size: 14px; display: flex; align-items: center; justify-content: center; width: 100%; height: 100%; background: #4CAF50; color: #000; font-weight: bold;">P</span>
                <% } %>
            </button>
        </form>
    </div>
</div>

<!-- Sidebar with Close Button -->
<div class="sidebar" id="sidebar">
    <div class="sidebar-close" onclick="closeSidebar()">×</div>
    
    <div class="sidebar-content">
        <div class="sidebar-header" style="padding: 20px; text-align: center; border-bottom: 1px solid #1c1c24;">
            <div style="width: 60px; height: 60px; border-radius: 50%; overflow: hidden; margin: 0 auto 10px; border: 2px solid #4CAF50;">
                <% if(loggeduser != null && loggeduser.getImg() != null) { %>
                    <img src="<%= request.getContextPath() %>/images/<%= loggeduser.getImg() %>" alt="Profile" style="width: 100%; height: 100%; object-fit: cover;">
                <% } else { %>
                    <div style="width: 100%; height: 100%; background: #4CAF50; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 20px;">P</div>
                <% } %>
            </div>
            <h4 style="margin: 0; color: #4CAF50;"><%= loggeduser != null ? loggeduser.getName() : "" %></h4>
            <p style="margin: 5px 0 0 0; color: #ccc; font-size: 12px;"><%= loggeduser != null ? loggeduser.getEmail() : "" %></p>
        </div>

        <% if(loggeduser != null){ %>
            <!-- Dashboard -->
            <form action="LoginPage.jsp">
    			<button type="submit" class="menu-btn">
     		   		<span style="font-size: 18px;">🏠</span> Dashboard
    			</button>
			</form>

            
            <!-- View Profile -->
            <form action="ShowPersonalServlet" method="post">
                <input type="hidden" name="id" value="<%= loggeduser.getId() %>">
                <button type="submit" class="menu-btn">
                    <span style="font-size: 18px;">👤</span> View Profile
                </button>
            </form>
            
            <!-- Track Orders -->
            <form action="ShowOrderServlet" method="get">
                <input type="hidden" name="uid" value="<%= loggeduser.getId()%>">
                <button type="submit" class="menu-btn">
                    <span style="font-size: 18px;">📦</span> My Orders
                </button>
            </form>
            
            <!-- Wishlist -->
            <form action="ShowwishlistServlet" method="get">
                <input type="hidden" name="action" value="view">
                <button type="submit" class="menu-btn">
                    <span style="font-size: 18px;">❤️</span> Wishlist
                    <span class="badge">12</span>
                </button>
            </form>
            
            <!-- Cart -->
            <a href="Cart.jsp">
                <input type="hidden" name="action" value="view">
                <button type="submit" class="menu-btn">
                    <span style="font-size: 18px;">🛒</span> Cart
                    <span class="badge">3</span>
                </button>
            </a>
            
            
            
           
          
                <form action="UpdateServlet" method="get" onsubmit="return confirmAction('Are you sure you want to update your info?')">
                    <input type="hidden" name="id" value="<%= loggeduser.getId() %>">
                    <button type="submit" class="action-btn" style="background: #4CAF50; color: #000;">
                        <span>✏️</span> UPDATE
                    </button>
                </form>
                
                <!-- LOGOUT -->
                <form action="LogoutServlet" method="get" onsubmit="return confirmAction('Are you sure you want to logout?')" style="margin-top: 10px;">
                    <input type="hidden" name="id" value="<%= loggeduser.getId() %>">
                    <button type="submit" class="action-btn" style="background: #ff4444; color: white;">
                        <span>🚪</span> LOGOUT
                    </button>
                </form>
            </div>
        <% } %>
    </div>
</div>

<!-- Sidebar Overlay -->
<div class="sidebar-overlay" id="sidebarOverlay" onclick="closeSidebar()"></div>

<!-- Right Sidebar (Profile) - Keep as is -->
<div class="sidebar2-overlay" onclick="closeProfile()"></div>
<div class="sidebar2" id="sidebar2">
    <% if(loggeduser != null){ %>
        <span class="close-btn" onclick="closeProfile()">&times;</span>
        <img src="<%= request.getContextPath() %>/images/<%= loggeduser.getImg() != null ? loggeduser.getImg() : "default.png" %>" alt="Profile Image">
        <h2><%= loggeduser.getName() %></h2>
        <div class="profile-info">
            <p><strong>Email:</strong> <span><%= loggeduser.getEmail() %></span></p>
            <p><strong>City:</strong> <span><%= loggeduser.getCity() %></span></p>
            <p><strong>Address:</strong> <span><%= loggeduser.getAddress() %></span></p>
            <p><strong>Contact:</strong> <span><%= loggeduser.getContact() %></span></p>
            <p><strong>Adhar:</strong> <span><%= loggeduser.getAdhar() %></span></p>
        </div>
        
      
        <div style="width: 90%; margin-top: 20px;">
            <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; text-align: center;">
                <form action="OrderServlet" method="get" style="display: contents;">
                    <input type="hidden" name="action" value="viewOrders">
                    <button type="submit" style="padding: 15px; background: #f7f7f7; border-radius: 8px; border: none; cursor: pointer; text-decoration: none; color: #333;">
                        <div style="font-size: 24px;">📦</div>
                        <div style="font-size: 12px; margin-top: 5px;">Orders</div>
                    </button>
                </form>
                <form action="WishlistServlet" method="post" style="display: contents;">
                    <input type="hidden" name="action" value="view">
                    <button type="submit" style="padding: 15px; background: #f7f7f7; border-radius: 8px; border: none; cursor: pointer; text-decoration: none; color: #333;">
                        <div style="font-size: 24px;">❤️</div>
                        <div style="font-size: 12px; margin-top: 5px;">Wishlist</div>
                    </button>
                </form>
                <form action="CartServlet" method="get" style="display: contents;">
                    <input type="hidden" name="action" value="view">
                    <button type="submit" style="padding: 15px; background: #f7f7f7; border-radius: 8px; border: none; cursor: pointer; text-decoration: none; color: #333;">
                        <div style="font-size: 24px;">🛒</div>
                        <div style="font-size: 12px; margin-top: 5px;">Cart</div>
                    </button>
                </form>
            </div>
        </div>
    <% } else { %>
        <p style="text-align:center; color:#888;">No data found</p>
    <% } %>
</div>

</body>
</html>