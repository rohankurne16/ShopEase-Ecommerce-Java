<%@page import="java.util.ArrayList"%>
<%@page import="com.TreckTrack.bin.Trekker"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Order Cancelled - TrekTrack</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #1c1c24;
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .message-container {
            text-align: center;
            background: #262632;
            padding: 50px;
            border-radius: 12px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.25);
            max-width: 500px;
        }
        h1 {
            font-size: 44px;
            color: #ff9800;
            margin-bottom: 20px;
        }
        p {
            font-size: 18px;
            margin-bottom: 30px;
            color: #ddd;
        }
        a.button {
            display: inline-block;
            padding: 12px 25px;
            background: #ff9800;
            color: #1c1c24;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            transition: background 0.3s, transform 0.2s;
        }
        a.button:hover {
            background: #e68900;
            transform: translateY(-2px);
        }
        i {
            margin-right: 10px;
        }
    </style>
</head>
<body>

<div class="message-container">
    <h1><i class="fas fa-ban"></i> Order Cancelled</h1>
    <p>Your order has been successfully cancelled.<br>
       If this was a mistake, you can place a new order anytime.</p>
       
      
  
	<form action="LoginPage.jsp">
		<button type="submit" style="background-color: white; border: none; height: 40px;width: 120px; font-size: 16px; color: green; border-radius: 10px;">
			Explore More..
		</button>
	
	</form>
</div>

</body>
</html>
