<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Verify OTP | ShopEase</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #1c1c24;
        color: #fff;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .otp-container {
        background: #2a2a35;
        padding: 35px;
        border-radius: 10px;
        width: 360px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.4);
        text-align: center;
    }

    .otp-container h2 {
        margin-bottom: 10px;
        color: #4CAF50;
    }

    .otp-container p {
        font-size: 14px;
        color: #ccc;
        margin-bottom: 20px;
    }

    .otp-input {
        width: 100%;
        padding: 12px;
        font-size: 20px;
        letter-spacing: 8px;
        text-align: center;
        border-radius: 6px;
        border: none;
        outline: none;
        margin-bottom: 15px;
    }

    .btn {
        width: 100%;
        padding: 12px;
        background: #4CAF50;
        color: white;
        font-size: 16px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
    }

    .btn:hover {
        background: #43a047;
    }

    .msg {
        margin-top: 15px;
        font-size: 14px;
        color: #ff8080;
    }

    .resend {
        margin-top: 15px;
        font-size: 13px;
    }

    .resend a {
        color: #4CAF50;
        text-decoration: none;
    }

    .resend a:hover {
        text-decoration: underline;
    }
</style>
</head>

<body>

<div class="otp-container">
    <h2>Verify OTP</h2>
    <p>Please enter the 6-digit OTP sent to your registered email</p>

    <form action="VerifyOTPServlet" method="post">
        <input type="text" name="otp" class="otp-input" maxlength="6" placeholder="••••••" required>

        <button type="submit" class="btn">Verify OTP</button>
    </form>

    <% if (request.getAttribute("error") != null) { %>
        <div class="msg"><%= request.getAttribute("error") %></div>
    <% } %>

    <form action="ResendOTPServlet" method="get">
    		<div class="resend">
        Didn’t receive OTP?
        <button type="submit" style="background: none;border: none;cursor: pointer;">Resend OTP</button>
    </div>
    </form>
</div>

</body>
</html>
