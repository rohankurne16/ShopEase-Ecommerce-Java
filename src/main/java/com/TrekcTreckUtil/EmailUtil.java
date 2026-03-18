package com.TrekcTreckUtil;

import java.sql.Date;
import java.util.Properties;
import jakarta.mail.*;
import jakarta.mail.internet.*;

public class EmailUtil {
	 final static String fromEmail = "rohankurne16@gmail.com";
     final static String password = "cdgupigdeethuham";

    public static void sendWelcomeEmail(String toEmail, String name) {
        

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");

        Session session = Session.getInstance(props,
            new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(fromEmail, password);
                }
            });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail, "ShopEase"));
            message.setRecipients(Message.RecipientType.TO,
                    InternetAddress.parse(toEmail));
            message.setSubject("Welcome to ShopEase - Your Ultimate Shopping Destination!");
          
            StringBuilder htmlContent = new StringBuilder();
            htmlContent.append("<!DOCTYPE html>")
                      .append("<html>")
                      .append("<head>")
                      .append("<meta charset=\"UTF-8\">")
                      .append("<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">")
                      .append("<style>")
                      .append("body {")
                      .append("    font-family: 'Arial', sans-serif;")
                      .append("    line-height: 1.6;")
                      .append("    color: #333;")
                      .append("    max-width: 600px;")
                      .append("    margin: 0 auto;")
                      .append("    padding: 20px;")
                      .append("    background-color: #f5f5f5;")
                      .append("}")
                      .append(".header {")
                      .append("    background: linear-gradient(135deg, #4CAF50 0%, #2E7D32 100%);")
                      .append("    color: white;")
                      .append("    padding: 30px;")
                      .append("    text-align: center;")
                      .append("    border-radius: 10px 10px 0 0;")
                      .append("}")
                      .append(".header h1 {")
                      .append("    margin: 0;")
                      .append("    font-size: 28px;")
                      .append("}")
                      .append(".content {")
                      .append("    background: white;")
                      .append("    padding: 30px;")
                      .append("    border-radius: 0 0 10px 10px;")
                      .append("    box-shadow: 0 4px 15px rgba(0,0,0,0.1);")
                      .append("}")
                      .append(".welcome-text {")
                      .append("    font-size: 18px;")
                      .append("    margin-bottom: 20px;")
                      .append("    color: #2c3e50;")
                      .append("}")
                      .append(".highlight {")
                      .append("    color: #4CAF50;")
                      .append("    font-weight: bold;")
                      .append("}")
                      .append(".features {")
                      .append("    background: #f8f9fa;")
                      .append("    padding: 20px;")
                      .append("    border-radius: 8px;")
                      .append("    margin: 25px 0;")
                      .append("}")
                      .append(".feature-item {")
                      .append("    display: flex;")
                      .append("    align-items: center;")
                      .append("    margin-bottom: 10px;")
                      .append("}")
                      .append(".feature-icon {")
                      .append("    color: #4CAF50;")
                      .append("    margin-right: 10px;")
                      .append("    font-size: 18px;")
                      .append("}")
                      .append(".cta-button {")
                      .append("    display: inline-block;")
                      .append("    background: #4CAF50;")
                      .append("    color: white;")
                      .append("    padding: 15px 30px;")
                      .append("    text-decoration: none;")
                      .append("    border-radius: 5px;")
                      .append("    font-weight: bold;")
                      .append("    font-size: 16px;")
                      .append("    margin: 20px 0;")
                      .append("    text-align: center;")
                      .append("}")
                      .append(".offer-banner {")
                      .append("    background: linear-gradient(135deg, #FF5722 0%, #FF9800 100%);")
                      .append("    color: white;")
                      .append("    padding: 15px;")
                      .append("    border-radius: 8px;")
                      .append("    text-align: center;")
                      .append("    margin: 25px 0;")
                      .append("}")
                      .append(".social-icons {")
                      .append("    text-align: center;")
                      .append("    margin: 25px 0;")
                      .append("}")
                      .append(".social-icon {")
                      .append("    display: inline-block;")
                      .append("    margin: 0 10px;")
                      .append("    color: #4CAF50;")
                      .append("    text-decoration: none;")
                      .append("    font-size: 20px;")
                      .append("}")
                      .append(".footer {")
                      .append("    text-align: center;")
                      .append("    color: #666;")
                      .append("    font-size: 14px;")
                      .append("    margin-top: 30px;")
                      .append("    padding-top: 20px;")
                      .append("    border-top: 1px solid #eee;")
                      .append("}")
                      .append(".company-logo {")
                      .append("    text-align: center;")
                      .append("    margin-bottom: 20px;")
                      .append("}")
                      .append(".company-logo h2 {")
                      .append("    color: #4CAF50;")
                      .append("    font-size: 24px;")
                      .append("    margin: 0;")
                      .append("}")
                      .append(".category-box {")
                      .append("    background: white;")
                      .append("    padding: 10px;")
                      .append("    border-radius: 5px;")
                      .append("    text-align: center;")
                      .append("    border: 1px solid #eee;")
                      .append("}")
                      .append("</style>")
                      .append("</head>")
                      .append("<body>")
                      .append("<div class=\"header\">")
                      .append("    <h1>Welcome to ShopEase!</h1>")
                      .append("    <p>Your One-Stop Ecommerce Destination</p>")
                      .append("</div>")
                      .append("<div class=\"content\">")
                      .append("    <div class=\"company-logo\">")
                      .append("        <h2>ShopEase</h2>")
                      .append("        <p>Premium Shopping Experience</p>")
                      .append("    </div>")
                      .append("    <div class=\"welcome-text\">")
                      .append("        Hello <span class=\"highlight\">").append(name).append("</span>,<br><br>")
                      .append("        We're thrilled to welcome you to <span class=\"highlight\">ShopEase</span> - where shopping meets convenience! ")
                      .append("        Your account has been successfully created and you're now part of our growing community of savvy shoppers.")
                      .append("    </div>")
                      .append("    <div class=\"features\">")
                      .append("        <h3 style=\"color: #4CAF50; margin-top: 0;\">What You Get:</h3>")
                      .append("        <div class=\"feature-item\">")
                      .append("            <span class=\"feature-icon\"></span>")
                      .append("            <span>Exclusive member-only discounts</span>")
                      .append("        </div>")
                      .append("        <div class=\"feature-item\">")
                      .append("            <span class=\"feature-icon\"></span>")
                      .append("            <span>Fast & secure checkout process</span>")
                      .append("        </div>")
                      .append("        <div class=\"feature-item\">")
                      .append("            <span class=\"feature-icon\"></span>")
                      .append("            <span>Real-time order tracking</span>")
                      .append("        </div>")
                      .append("        <div class=\"feature-item\">")
                      .append("            <span class=\"feature-icon\"></span>")
                      .append("            <span>24/7 customer support</span>")
                      .append("        </div>")
                      .append("        <div class=\"feature-item\">")
                      .append("            <span class=\"feature-icon\"></span>")
                      .append("            <span>Wishlist & saved items</span>")
                      .append("        </div>")
                      .append("    </div>")
                      .append("    <div class=\"offer-banner\">")
                      .append("        <h3 style=\"margin: 0;\">SPECIAL WELCOME OFFER!</h3>")
                      .append("        <p style=\"margin: 10px 0 0 0; font-size: 20px; font-weight: bold;\">")
                      .append("            Get <span style=\"font-size: 24px;\">15% OFF</span> on your first order!")
                      .append("        </p>")
                      .append("        <p style=\"margin: 5px 0 0 0;\">Use code: <strong>WELCOME15</strong></p>")
                      .append("    </div>")
                      .append("    <div style=\"text-align: center;\">")
                      .append("        <a href=\"http://localhost:8080/ShopEase/Dashboard.jsp\" class=\"cta-button\">")
                      .append("            Start Shopping Now &rarr;")
                      .append("        </a>")
                      .append("    </div>")
                
                      .append("    <div class=\"footer\">")
                      .append("        <p>&copy; 2024 ShopEase. All rights reserved.</p>")
                      .append("        <p>123 Shopping Street, Mumbai, Maharashtra 400001</p>")
                      .append("        <p>Contact: support@shopease.com | +91 98765 43210</p>")
                      .append("        <p>")
                      .append("            <a href=\"#\" style=\"color: #4CAF50; text-decoration: none;\">Privacy Policy</a> | ")
                      .append("            <a href=\"#\" style=\"color: #4CAF50; text-decoration: none;\">Terms of Service</a> | ")
                      .append("            <a href=\"#\" style=\"color: #4CAF50; text-decoration: none;\">Unsubscribe</a>")
                      .append("        </p>")
                      .append("    </div>")
                      .append("</div>")
                      .append("</body>")
                      .append("</html>");

          
            MimeMultipart multipart = new MimeMultipart();
            MimeBodyPart htmlPart = new MimeBodyPart();
            htmlPart.setContent(htmlContent.toString(), "text/html; charset=UTF-8");
            multipart.addBodyPart(htmlPart);

            message.setContent(multipart);
            message.saveChanges(); // Save the changes

            Transport.send(message);
            System.out.println("Welcome email sent successfully to: " + toEmail);

        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("Failed to send email to: " + toEmail);
        }
    }
    
    public static void sendOrderConfirmationEmail(
            String toEmail,
            String customerName,
            String productName,   
            Date date,
            double d,
            String shippingAddress,
            String paymentMethod) {

					Properties props = new Properties();
					props.put("mail.smtp.auth", "true");
					props.put("mail.smtp.starttls.enable", "true");
					props.put("mail.smtp.host", "smtp.gmail.com");
					props.put("mail.smtp.port", "587");
					props.put("mail.smtp.ssl.trust", "smtp.gmail.com");
					
					Session session = Session.getInstance(props,
							new Authenticator() {
							protected PasswordAuthentication getPasswordAuthentication() {
								return new PasswordAuthentication(fromEmail, password);
							}
						});
					
					try {
					Message message = new MimeMessage(session);
					message.setFrom(new InternetAddress(fromEmail, "ShopEase"));
					message.setRecipients(Message.RecipientType.TO,
					InternetAddress.parse(toEmail));
					message.setSubject("Order Confirmed! Your ShopEase Order #" + productName);
					
					// Create HTML content
					StringBuilder htmlContent = new StringBuilder();
					htmlContent.append("<!DOCTYPE html>")
					.append("<html>")
					.append("<head>")
					.append("<meta charset=\"UTF-8\">")
					.append("<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">")
					.append("<style>")
					.append("body {")
					.append("    font-family: 'Arial', sans-serif;")
					.append("    line-height: 1.6;")
					.append("    color: #333;")
					.append("    max-width: 600px;")
					.append("    margin: 0 auto;")
					.append("    padding: 20px;")
					.append("    background-color: #f5f5f5;")
					.append("}")
					.append(".header {")
					.append("    background: linear-gradient(135deg, #4CAF50 0%, #2E7D32 100%);")
					.append("    color: white;")
					.append("    padding: 30px;")
					.append("    text-align: center;")
					.append("    border-radius: 10px 10px 0 0;")
					.append("}")
					.append(".header h1 {")
					.append("    margin: 0;")
					.append("    font-size: 28px;")
					.append("}")
					.append(".content {")
					.append("    background: white;")
					.append("    padding: 30px;")
					.append("    border-radius: 0 0 10px 10px;")
					.append("    box-shadow: 0 4px 15px rgba(0,0,0,0.1);")
					.append("}")
					.append(".highlight {")
					.append("    color: #4CAF50;")
					.append("    font-weight: bold;")
					.append("}")
					.append(".order-details {")
					.append("    background: #f8f9fa;")
					.append("    padding: 20px;")
					.append("    border-radius: 8px;")
					.append("    margin: 20px 0;")
					.append("    border-left: 4px solid #4CAF50;")
					.append("}")
					.append(".info-row {")
					.append("    display: flex;")
					.append("    justify-content: space-between;")
					.append("    margin: 10px 0;")
					.append("    padding: 8px 0;")
					.append("    border-bottom: 1px solid #eee;")
					.append("}")
					.append(".delivery-notice {")
					.append("    background: #fff8e1;")
					.append("    padding: 20px;")
					.append("    border-radius: 8px;")
					.append("    margin: 20px 0;")
					.append("    border-left: 4px solid #ff9800;")
					.append("}")
					.append(".action-buttons {")
					.append("    text-align: center;")
					.append("    margin: 30px 0;")
					.append("}")
					.append(".btn {")
					.append("    display: inline-block;")
					.append("    padding: 12px 25px;")
					.append("    margin: 0 10px 10px 0;")
					.append("    text-decoration: none;")
					.append("    border-radius: 5px;")
					.append("    font-weight: bold;")
					.append("    font-size: 14px;")
					.append("}")
					.append(".btn-primary {")
					.append("    background: #4CAF50;")
					.append("    color: white;")
					.append("}")
					.append(".btn-secondary {")
					.append("    background: #f44336;")
					.append("    color: white;")
					.append("}")
					.append(".btn-outline {")
					.append("    background: white;")
					.append("    color: #4CAF50;")
					.append("    border: 2px solid #4CAF50;")
					.append("}")
					.append(".footer {")
					.append("    text-align: center;")
					.append("    color: #666;")
					.append("    font-size: 14px;")
					.append("    margin-top: 30px;")
					.append("    padding-top: 20px;")
					.append("    border-top: 1px solid #eee;")
					.append("}")
					.append(".cancellation-policy {")
					.append("    font-size: 12px;")
					.append("    color: #999;")
					.append("    margin-top: 20px;")
					.append("    padding: 15px;")
					.append("    background: #f9f9f9;")
					.append("    border-radius: 5px;")
					.append("}")
					.append("</style>")
					.append("</head>")
					.append("<body>")
					.append("<div class=\"header\">")
					.append("    <h1>✅ Order Confirmed!</h1>")
					.append("    <p>Thank you for shopping with ShopEase</p>")
					.append("</div>")
					.append("<div class=\"content\">")
					.append("    <p>Dear <span class=\"highlight\">").append(customerName).append("</span>,</p>")
					.append("    <p>We're excited to let you know that your order <span class=\"highlight\">#").append(productName).append("</span> has been successfully placed and is being processed.</p>")
					
					.append("    <div class=\"delivery-notice\">")
					.append("        <h3 style=\"margin-top: 0; color: #ff9800;\">📦 Delivery Information</h3>")
					.append("        <p>Your order is expected to reach your provided address within <span class=\"highlight\">5-7 business days</span>.</p>")
					.append("        <p><strong>Delivery Address:</strong><br>").append(shippingAddress).append("</p>")
					.append("    </div>")
					
					.append("    <div class=\"order-details\">")
					.append("        <h3 style=\"color: #4CAF50; margin-top: 0;\">📋 Order Summary</h3>")
					.append("        <div class=\"info-row\">")
					.append("            <span>Order Details:</span>")
					.append("            <span><strong>#").append(productName).append("</strong></span>")
					.append("        </div>")
					.append("        <div class=\"info-row\">")
					.append("            <span>Order Date:</span>")
					.append("            <span>").append(date).append("</span>")
					.append("        </div>")
					.append("        <div class=\"info-row\">")
					.append("            <span>Total Amount:</span>")
					.append("            <span><strong>₹").append(d).append("</strong></span>")
					.append("        </div>")
					.append("        <div class=\"info-row\">")
					.append("            <span>Payment Method:</span>")
					.append("            <span>").append(paymentMethod).append("</span>")
					.append("        </div>")
					.append("    </div>")
					
					
					
				
					.append("    <p>Best regards,<br><strong>The ShopEase Team</strong></p>")
					
					.append("    <div class=\"footer\">")
					.append("        <p>&copy; 2024 ShopEase. All rights reserved.</p>")
					.append("        <p>123 Shopping Street, Mumbai, Maharashtra 400001</p>")
					.append("        <p>Contact: support@shopease.com | +91 98765 43210</p>")
					.append("        <p>")
					.append("            <a href=\"http://localhost:8080/ShopEase/PrivacyPolicy.jsp\" style=\"color: #4CAF50; text-decoration: none;\">Privacy Policy</a> | ")
					.append("            <a href=\"http://localhost:8080/ShopEase/Terms.jsp\" style=\"color: #4CAF50; text-decoration: none;\">Terms of Service</a>")
					.append("        </p>")
					.append("    </div>")
					.append("</div>")
					.append("</body>")
					.append("</html>");
					
				
					MimeMultipart multipart = new MimeMultipart();
					MimeBodyPart htmlPart = new MimeBodyPart();
					htmlPart.setContent(htmlContent.toString(), "text/html; charset=UTF-8");
					multipart.addBodyPart(htmlPart);
					
					message.setContent(multipart);
					message.saveChanges();
					
					Transport.send(message);
					System.out.println("Order confirmation email sent successfully to: " + toEmail);
					
					} catch (Exception e) {
					e.printStackTrace();
					System.err.println("Failed to send order confirmation email to: " + toEmail);
					}
			}
    
    public static String sendForgotPasswordOTP(String toEmail, String userName) {

      
        String otp = String.valueOf((int)(Math.random() * 900000) + 100000);

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");

        Session session = Session.getInstance(props,
            new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(fromEmail, password);
                }
            });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail, "ShopEase"));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject(" OTP for Password Reset - ShopEase");

            String htmlContent =
                "<!DOCTYPE html>" +
                "<html><head><meta charset='UTF-8'>" +
                "<style>" +
                "body{font-family:Arial;background:#f5f5f5;padding:20px;}" +
                ".box{max-width:500px;margin:auto;background:#fff;padding:30px;border-radius:10px;}" +
                ".otp{font-size:32px;font-weight:bold;color:#4CAF50;text-align:center;letter-spacing:5px;}" +
                ".footer{text-align:center;font-size:13px;color:#777;margin-top:20px;}" +
                "</style></head>" +
                "<body>" +
                "<div class='box'>" +
                "<h2>Password Reset Request</h2>" +
                "<p>Hello <strong>" + userName + "</strong>,</p>" +
                "<p>We received a request to reset your ShopEase account password.</p>" +
                "<p>Your One-Time Password (OTP) is:</p>" +
                "<div class='otp'>" + otp + "</div>" +
                "<p>This OTP is valid for <strong>5 minutes</strong>. Please do not share it with anyone.</p>" +
                "<p>If you did not request this, please ignore this email.</p>" +
                "<div class='footer'>© 2024 ShopEase | Secure Shopping</div>" +
                "</div></body></html>";

            MimeMultipart multipart = new MimeMultipart();
            MimeBodyPart htmlPart = new MimeBodyPart();
            htmlPart.setContent(htmlContent, "text/html; charset=UTF-8");
            multipart.addBodyPart(htmlPart);

            message.setContent(multipart);
            Transport.send(message);

            System.out.println("OTP email sent successfully to: " + toEmail);
            return otp; // IMPORTANT: return OTP

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    public static String sendDeliveryOTP(String toEmail, String userName, int orderId, String prodname) {

       
        String deliveryOtp = String.valueOf((int)(Math.random() * 900000) + 100000);

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");

        Session session = Session.getInstance(props,
            new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(fromEmail, password);
                }
            });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail, "ShopEase"));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject(" Delivery OTP for Order #" + prodname + " - ShopEase");

            String htmlContent =
                "<!DOCTYPE html>" +
                "<html><head><meta charset='UTF-8'>" +
                "<style>" +
                "body{font-family:Arial;background:#f5f5f5;padding:20px;}" +
                ".box{max-width:500px;margin:auto;background:#fff;padding:30px;border-radius:10px;}" +
                ".otp{font-size:32px;font-weight:bold;color:#FF5722;text-align:center;letter-spacing:5px;}" +
                ".footer{text-align:center;font-size:13px;color:#777;margin-top:20px;}" +
                "</style></head>" +
                "<body>" +
                "<div class='box'>" +
                "<h2>Order Delivery Confirmation</h2>" +
                "<p>Hello <strong>" + userName + "</strong>,</p>" +
                "<p>Your order <strong>"+ prodname +"</strong> is out for delivery.</p>" +
                "<p>Please share the following OTP with the delivery executive to confirm delivery:</p>" +
                "<div class='otp'>" + deliveryOtp + "</div>" +
                "<p>This OTP is valid for <strong>15 minutes</strong>.</p>" +
                "<p><strong>Do not share this OTP</strong> unless you have received the order.</p>" +
                "<div class='footer'>© 2024 ShopEase | Happy Shopping</div>" +
                "</div></body></html>";

            MimeMultipart multipart = new MimeMultipart();
            MimeBodyPart htmlPart = new MimeBodyPart();
            htmlPart.setContent(htmlContent, "text/html; charset=UTF-8");
            multipart.addBodyPart(htmlPart);

            message.setContent(multipart);
            Transport.send(message);

           
            return deliveryOtp;   

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

	    
}