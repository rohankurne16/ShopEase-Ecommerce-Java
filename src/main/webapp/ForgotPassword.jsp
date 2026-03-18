<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Forgot Password</title>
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
    .card {
        background: #2a2a35;
        padding: 30px;
        border-radius: 8px;
        width: 350px;
    }
    h2 {
        text-align: center;
    }
    input {
        width: 94%;
        padding: 10px;
        margin-top: 10px;
        border-radius: 4px;
        border: none;
    }
    button {
        width: 100%;
        padding: 10px;
        margin-top: 15px;
        background: #4caf50;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }
    .msg {
        margin-top: 10px;
        text-align: center;
        color: #ff8080;
    }
</style>
</head>
<body>

<div class="card">
    <h2>Forgot Password</h2>
    <form action="ForgotPasswordServlet" method="post">
        <input type="email" name="email" placeholder="Enter registered email" required>
        
         <% if (request.getAttribute("error") != null) { %>
    		<div style="color:red; text-align:center; margin-bottom:10px;">
     			   	<%= request.getAttribute("error") %>
    		</div>
		<% } %>
		
        <button type="submit">Verify Email</button>
    </form>

   
</div>

</body>
</html>
