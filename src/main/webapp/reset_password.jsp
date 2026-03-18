<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    
    Boolean verified = (Boolean) session.getAttribute("otpVerified");
    if (verified == null || !verified) {
        response.sendRedirect("ForgotPassword.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Reset Password</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #1c1c24;
        color: #fff;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .box {
        background: #2a2a35;
        padding: 30px;
        border-radius: 8px;
        width: 320px;
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #4CAF50;
    }

    input {
        width: 100%;
        padding: 10px;
        margin: 8px 0;
        border-radius: 4px;
        border: none;
    }

    button {
        width: 100%;
        padding: 10px;
        background: #4CAF50;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }

    .msg {
        margin-top: 10px;
        color: #ff8080;
        text-align: center;
    }
</style>
</head>

<body>

<div class="box">
    <h2>Reset Password</h2>

    <form action="ResetPasswordServlet" method="post">
        <input type="password" name="password" placeholder="New Password" required>
        <input type="password" name="confirm" placeholder="Confirm Password" required>
        <button type="submit">Update Password</button>
    </form>

    <% if (request.getAttribute("error") != null) { %>
        <div class="msg"><%= request.getAttribute("error") %></div>
    <% } %>
</div>

</body>
</html>
