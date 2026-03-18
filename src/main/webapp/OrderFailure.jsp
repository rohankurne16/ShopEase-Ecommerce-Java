<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Order Failed - TrekTrack</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #1c1c24; color: #fff; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .message-container { text-align: center; background: #262632; padding: 50px; border-radius: 12px; box-shadow: 0 8px 24px rgba(0,0,0,0.2); max-width: 500px; }
        h1 { font-size: 48px; color: #f44336; margin-bottom: 20px; }
        p { font-size: 18px; margin-bottom: 30px; }
        a.button { display: inline-block; padding: 12px 25px; background: #f44336; color: #fff; border-radius: 8px; text-decoration: none; font-weight: bold; transition: background 0.3s; }
        a.button:hover { background: #d32f2f; }
        i { margin-right: 10px; }
    </style>
</head>
<body>
    <div class="message-container">
        <h1><i class="fas fa-times-circle"></i> Order Failed</h1>
        <p>Oops! Something went wrong while placing your order. Please try again.</p>
        <a href="checkout2.jsp" class="button"><i class="fas fa-arrow-left"></i> Go Back to Checkout</a>
    </div>
</body>
</html>
