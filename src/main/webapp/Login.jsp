<%@page import="com.TreckTrack.bin.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | ShopEase - Online Shopping App</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
    }

    /* Header/Navigation */
    .header {
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        background: white;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        padding: 15px 50px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        z-index: 1000;
    }

    .logo {
        font-size: 24px;
        font-weight: bold;
        color: #667eea;
        text-decoration: none;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .logo i {
        font-size: 28px;
    }

    .nav-links {
        display: flex;
        gap: 30px;
        align-items: center;
    }

    .nav-links a {
        text-decoration: none;
        color: #333;
        font-weight: 500;
        transition: color 0.3s;
        display: flex;
        align-items: center;
        gap: 5px;
    }

    .nav-links a:hover {
        color: #667eea;
    }

    .nav-links a i {
        font-size: 18px;
    }

    .cart-icon {
        position: relative;
    }

    .cart-count {
        position: absolute;
        top: -8px;
        right: -8px;
        background: #ff4d4d;
        color: white;
        border-radius: 50%;
        padding: 2px 6px;
        font-size: 12px;
    }

    /* Main Container */
    .container {
        display: flex;
        max-width: 1200px;
        width: 100%;
        background: white;
        border-radius: 20px;
        overflow: hidden;
        box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        margin-top: 80px;
    }

    /* Left Side - Promotional */
    .promo-section {
        flex: 1;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 40px;
        color: white;
        display: flex;
        flex-direction: column;
        justify-content: center;
    }

    .promo-section h1 {
        font-size: 36px;
        margin-bottom: 20px;
        line-height: 1.3;
    }

    .promo-section p {
        font-size: 16px;
        margin-bottom: 30px;
        opacity: 0.9;
        line-height: 1.6;
    }

    .features {
        list-style: none;
    }

    .features li {
        margin-bottom: 15px;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .features li i {
        font-size: 20px;
    }

    /* Right Side - Login Form */
    .form-section {
        flex: 1;
        padding: 40px;
        background: white;
    }

    .form-section h2 {
        font-size: 28px;
        color: #333;
        margin-bottom: 10px;
    }

    .welcome-text {
        color: #666;
        margin-bottom: 30px;
        font-size: 14px;
    }

    .input-group {
        margin-bottom: 20px;
    }

    .input-group label {
        display: block;
        margin-bottom: 8px;
        color: #555;
        font-weight: 500;
        font-size: 14px;
    }

    .input-wrapper {
        position: relative;
        display: flex;
        align-items: center;
    }

    .input-wrapper i {
        position: absolute;
        left: 12px;
        color: #999;
        font-size: 16px;
    }

    .input-wrapper input {
        width: 100%;
        padding: 12px 12px 12px 40px;
        border: 1px solid #ddd;
        border-radius: 8px;
        font-size: 14px;
        transition: all 0.3s;
    }

    .input-wrapper input:focus {
        outline: none;
        border-color: #667eea;
        box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    }

    .toggle-password {
        position: absolute;
        right: 12px;
        cursor: pointer;
        color: #999;
    }

    .remember-forgot {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
    }

    .remember-me {
        display: flex;
        align-items: center;
        gap: 5px;
        color: #666;
        font-size: 14px;
    }

    .remember-me input[type="checkbox"] {
        width: 16px;
        height: 16px;
        accent-color: #667eea;
    }

    .forgot-link {
        color: #667eea;
        text-decoration: none;
        font-size: 14px;
    }

    .forgot-link:hover {
        text-decoration: underline;
    }

    .btn-login {
        width: 100%;
        padding: 14px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border: none;
        border-radius: 8px;
        color: white;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: transform 0.3s, box-shadow 0.3s;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    .btn-login:hover {
        transform: translateY(-2px);
        box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
    }

    .btn-login i {
        font-size: 18px;
    }

    .error-message {
        background: #fee;
        color: #ff4d4d;
        padding: 10px;
        border-radius: 8px;
        margin-bottom: 20px;
        font-size: 14px;
        display: flex;
        align-items: center;
        gap: 8px;
        border: 1px solid #ffcdd2;
    }

    .error-message i {
        font-size: 16px;
    }

    .register-link {
        text-align: center;
        margin-top: 20px;
        color: #666;
        font-size: 14px;
    }

    .register-link a {
        color: #667eea;
        text-decoration: none;
        font-weight: 600;
    }

    .register-link a:hover {
        text-decoration: underline;
    }

    .social-login {
        margin-top: 30px;
        text-align: center;
    }

    .social-login p {
        color: #999;
        font-size: 14px;
        margin-bottom: 15px;
        position: relative;
    }

    .social-login p::before,
    .social-login p::after {
        content: "";
        position: absolute;
        top: 50%;
        width: 30%;
        height: 1px;
        background: #ddd;
    }

    .social-login p::before {
        left: 0;
    }

    .social-login p::after {
        right: 0;
    }

    .social-icons {
        display: flex;
        justify-content: center;
        gap: 15px;
    }

    .social-icon {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        background: #f5f5f5;
        display: flex;
        align-items: center;
        justify-content: center;
        color: #666;
        text-decoration: none;
        transition: all 0.3s;
    }

    .social-icon:hover {
        background: #667eea;
        color: white;
        transform: translateY(-2px);
    }

    @media (max-width: 768px) {
        .header {
            padding: 15px 20px;
        }

        .container {
            flex-direction: column;
            margin-top: 100px;
        }

        .promo-section {
            padding: 30px;
        }

        .promo-section h1 {
            font-size: 28px;
        }

        .nav-links span {
            display: none;
        }
    }
</style>
</head>
<body>



<!-- Main Content -->
<div class="container">
    <!-- Left Promotional Section -->
    <div class="promo-section">
        <h1>Welcome Back to ShopEase!</h1>
        <p>Your one-stop destination for the best online shopping experience. Discover amazing deals and exclusive offers just for you.</p>
        
        <ul class="features">
            <li>
                <i class="fas fa-truck"></i>
                <span>Free Delivery on orders above ₹499</span>
            </li>
            <li>
                <i class="fas fa-shield-alt"></i>
                <span>100% Secure Payments</span>
            </li>
            <li>
                <i class="fas fa-undo-alt"></i>
                <span>30-Day Easy Returns</span>
            </li>
            <li>
                <i class="fas fa-headset"></i>
                <span>24/7 Customer Support</span>
            </li>
        </ul>
    </div>

    <!-- Right Login Form Section -->
    <div class="form-section">
        <h2>Login to Your Account</h2>
        <p class="welcome-text">Welcome back! Please enter your details to continue shopping.</p>

        <!-- Display error message if any -->
        <% if (request.getAttribute("error") != null) { %>
            <div class="error-message">
                <i class="fas fa-exclamation-circle"></i>
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="LoginServlet" method="post">
            <div class="input-group">
                <label>Email Address</label>
                <div class="input-wrapper">
                    <i class="fas fa-envelope"></i>
                    <input type="email" name="email" placeholder="Enter your email" required>
                </div>
            </div>

            <div class="input-group">
                <label>Password</label>
                <div class="input-wrapper">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" id="password" placeholder="Enter your password" required>
                    <i class="fas fa-eye toggle-password" onclick="togglePassword()"></i>
                </div>
            </div>

            <div class="remember-forgot">
                <label class="remember-me">
                    <input type="checkbox" name="remember"> Remember me
                </label>
                <a href="ForgotPassword.jsp" class="forgot-link">Forgot Password?</a>
            </div>

            <button type="submit" class="btn-login">
                <i class="fas fa-sign-in-alt"></i>
                Login
            </button>
        </form>

        <div class="register-link">
            Don't have an account? <a href="Register.jsp">Create Account</a>
        </div>

        <div class="social-login">
            <p>Or login with</p>
            <div class="social-icons">
                <a href="#" class="social-icon"><i class="fab fa-google"></i></a>
                <a href="#" class="social-icon"><i class="fab fa-facebook-f"></i></a>
                <a href="#" class="social-icon"><i class="fab fa-amazon"></i></a>
            </div>
        </div>
    </div>
</div>

<script>
    function togglePassword() {
        const passwordInput = document.getElementById('password');
        const toggleIcon = document.querySelector('.toggle-password');
        
        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
            toggleIcon.classList.remove('fa-eye');
            toggleIcon.classList.add('fa-eye-slash');
        } else {
            passwordInput.type = 'password';
            toggleIcon.classList.remove('fa-eye-slash');
            toggleIcon.classList.add('fa-eye');
        }
    }

    // Update cart count (you can modify this based on your actual cart data)
    function updateCartCount() {
        // This would typically come from a session or cookie
        const cartCount = document.querySelector('.cart-count');
        // Example: cartCount.textContent = getCartItemCount();
    }

    // Call on page load
    window.onload = function() {
        updateCartCount();
    };
</script>

</body>
</html>