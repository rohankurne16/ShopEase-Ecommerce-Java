<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Register | Trek Track</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #1c1c24;
        color: #fff;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
    }

    .form-box {
        background: #2d2d39;
        width: 420px;
        padding: 35px;
        border-radius: 16px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.6);
    }

    .form-box h2 {
        text-align: center;
        color: #4CAF50;
        margin-bottom: 25px;
    }

    .input-group {
        margin-bottom: 15px;
    }

    .input-group label {
        display: block;
        font-size: 14px;
        margin-bottom: 6px;
        color: #ccc;
    }

    .input-group input {
        width: 100%;
        padding: 12px;
        border-radius: 8px;
        border: none;
        outline: none;
        font-size: 14px;
    }

    .input-group input[type="file"] {
        background: #fff;
        padding: 8px;
    }

    .input-group input:focus {
        outline: 2px solid #4CAF50;
    }

    .btn {
        width: 100%;
        padding: 12px;
        background: #4CAF50;
        border: none;
        border-radius: 8px;
        color: #fff;
        font-size: 16px;
        cursor: pointer;
        margin-top: 10px;
    }

    .btn:hover {
        background: #43a047;
    }

    .link {
        text-align: center;
        margin-top: 15px;
        font-size: 14px;
    }

    .link a {
        color: #4CAF50;
        text-decoration: none;
    }
</style>
</head>

<body>

<div class="form-box">
    <h2>Trekker Registration</h2>
    
   
    

    <!-- IMPORTANT: multipart for image upload -->
    <form action="RegisterServlet" method="post" enctype="multipart/form-data">

        <div class="input-group">
            <label>Name</label>
            <input type="text" name="name" required>
        </div>

        <div class="input-group">
            <label>City</label>
            <input type="text" name="city" required>
        </div>

        <div class="input-group">
            <label>Address</label>
            <input type="text" name="address" required>
        </div>

        <div class="input-group">
            <label>Aadhar Number</label>
            <input type="text" name="adhar" required>
        </div>

        <div class="input-group">
            <label>Contact</label>
            <input type="text" name="contact" required>
        </div>

        <div class="input-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <div class="input-group">
            <label>Confirm Password</label>
            <input type="password" name="confirmPassword" required>
        </div>

        <!-- IMAGE UPLOAD -->
        <div class="input-group">
            <label>Upload Profile Image</label>
            <input type="file" name="profileImage" accept="image/*" required>
        </div>
        
        <div class="input-group">
            <label>Enter Country</label>
            <input type="text" name="country" required>
        </div>
        
        <div class="input-group">
            <label>Enter State</label>
            <input type="text" name="state" required>
        </div>
        
        <div class="input-group">
            <label> Enter your Pincode </label>
            <input type="text" name="pincode" required>
        </div>
        
     <% if (request.getAttribute("error") != null) { %>
	    <div style="color:red; text-align:center; margin-bottom:10px;">
	        <%= request.getAttribute("error") %>
	    </div>
	<% } %>
      


        <button type="submit" class="btn">Register</button>
    </form>

    <div class="link">
        Already registered? <a href="Login.jsp">Login here</a>
    </div>
</div>

</body>
</html>
