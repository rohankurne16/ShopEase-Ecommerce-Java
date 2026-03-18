<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Trek Track | Trekker Management System</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #1c1c24;
        color: #fff;
    }

    /* Navbar */
    .navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 40px;
        background: #2d2d39;
        box-shadow: 0 5px 20px rgba(0,0,0,0.5);
    }

    .navbar h2 {
        margin: 0;
        color: #4CAF50;
    }

    .nav-links a {
        margin-left: 20px;
        text-decoration: none;
        color: #fff;
        font-size: 15px;
        transition: 0.3s;
    }

    .nav-links a:hover {
        color: #4CAF50;
    }

    .btn {
        padding: 8px 16px;
        border-radius: 6px;
        background: #4CAF50;
        color: #fff !important;
    }

    .btn:hover {
        background: #43a047;
    }

    /* Hero section */
    .hero {
        text-align: center;
        padding: 80px 20px;
    }

    .hero h1 {
        font-size: 40px;
        margin-bottom: 15px;
    }

    .hero p {
        color: #ccc;
        font-size: 18px;
        margin-bottom: 30px;
    }

    .hero a {
        text-decoration: none;
        margin: 10px;
        padding: 12px 25px;
        border-radius: 8px;
        background: #4CAF50;
        color: #fff;
        font-size: 16px;
    }

    /* Features */
    .features {
        display: flex;
        justify-content: center;
        gap: 30px;
        padding: 50px;
        flex-wrap: wrap;
    }

    .card {
        background: #2d2d39;
        width: 360px;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        text-align: center;
    }
    .card-img {
    width: 100%;          /* image takes full card width */
    height: 280px;        /* fixed height for equal size */
    object-fit: cover;    /* crop image nicely */
    border-radius: 12px;
    margin: 15px 0;
}
    

    .card h3 {
        color: #4CAF50;
        margin-bottom: 10px;
    }

    .card p {
        color: #ccc;
        font-size: 14px;
    }

    /* Footer */
    footer {
        background: #2d2d39;
        text-align: center;
        padding: 15px;
        color: #aaa;
        font-size: 14px;
        margin-top: 40px;
    }
</style>

</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h2>Trek Track</h2>
    <div class="nav-links">
        <a href="Index.jsp">Home</a>
        <a href="Login.jsp">Login</a>
        <a href="Register.jsp" class="btn">Register</a>
    </div>
</div>

<!-- Hero Section -->
<div class="hero">
    <h1>Welcome to Trek Track</h1>
    <p>A smart Trekker Management System built using Advanced Java (CRUD Based)</p>
    <a href="Login.jsp">Login</a>
    <a href="Register.jsp">Register</a>
</div>


    <!-- Features Section -->
<div class="features">

    <div class="card">
        
        <h3>Trekker Registration</h3>
        <img src="images/img1.jpg" alt="Trekker Registration" class="card-img">
        <p>Register new trekkers and store their details securely in the database.</p>
    </div>

    <div class="card">
        
        <h3>Secure Login</h3>
        <img src="images/img1.jpg" alt="Secure Login" class="card-img">
        <p>Authentication system with session handling and password protection.</p>
    </div>

    <div class="card">
      
        <h3>CRUD Operations</h3>
          <img src="images/img1.jpg" alt="Admin Panel" class="card-img">
        <p>Admin can Create, Read, Update and Delete trekker records efficiently.</p>
    </div>




</div>

<!-- Footer -->
<footer>
    © 2025 Trek Track | Advanced Java CRUD Project
</footer>

</body>
</html>
