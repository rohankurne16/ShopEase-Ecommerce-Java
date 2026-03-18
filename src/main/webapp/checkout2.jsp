<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="com.TreckTrack.bin.Trekker"%>
<%
    // Get logged-in user
    Trekker user = (Trekker) session.getAttribute("loggeduser");
    if(user == null) {
        response.sendRedirect("LoginPage.jsp");
        return;
    }

    // Cart totals from session
    Double subtotal = (Double) session.getAttribute("subtotal");
    Double tax = (Double) session.getAttribute("tax");
    Double shipping = 5.0;
    
    if(subtotal == null) subtotal = 0.0;
    if(tax == null) tax = 0.0;
    
    Double total = subtotal + tax + shipping;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Checkout - TrekTrack</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* ---------------- General Styles ---------------- */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #1c1c24; color: #fff; line-height: 1.6; }
        .header-space { height: 90px; } /* Fixed header height */
        a { text-decoration: none; color: inherit; }

        /* ---------------- Checkout Container ---------------- */
        .checkout-container { max-width: 1200px; margin: 0 auto; padding: 30px 20px; }

    
        /* Checkout Grid */
        .checkout-content { display: grid; grid-template-columns: 2fr 1fr; gap: 30px; }
        @media (max-width: 992px) { .checkout-content { grid-template-columns: 1fr; } }

        /* Checkout Form */
        .checkout-form { background: #262632; padding: 30px; border-radius: 12px; box-shadow: 0 8px 24px rgba(0,0,0,0.2); }
        .form-title { font-size: 22px; margin-bottom: 25px; padding-bottom: 15px; border-bottom: 2px solid #333; display: flex; align-items: center; gap: 10px; color: #4CAF50; }
        .form-title i { font-size: 20px; }
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        @media (max-width: 768px) { .form-grid { grid-template-columns: 1fr; } }
        .form-group { margin-bottom: 20px; }
        .form-group.full-width { grid-column: span 2; }
        @media (max-width: 768px) { .form-group.full-width { grid-column: span 1; } }
        label { display: block; margin-bottom: 8px; font-size: 14px; color: #ccc; font-weight: 500; }
        input, select, textarea { width: 100%; padding: 12px 15px; background: #1c1c24; border: 1px solid #444; border-radius: 8px; color: #fff; font-size: 15px; transition: border-color 0.3s; }
        input:focus, select:focus, textarea:focus { outline: none; border-color: #4CAF50; box-shadow: 0 0 0 2px rgba(76, 175, 80, 0.2); }

        /* Order Summary */
        .order-summary { background: #262632; padding: 30px; border-radius: 12px; box-shadow: 0 8px 24px rgba(0,0,0,0.2); position: sticky; top: 110px; height: fit-content; }
        @media (max-width: 992px) { .order-summary { position: static; } }
        .summary-title { font-size: 22px; margin-bottom: 25px; padding-bottom: 15px; border-bottom: 2px solid #333; display: flex; align-items: center; gap: 10px; color: #4CAF50; }
        .summary-title i { font-size: 20px; }
        .summary-row { display: flex; justify-content: space-between; margin-bottom: 15px; padding-bottom: 15px; border-bottom: 1px solid #333; }
        .summary-row:last-child { border-bottom: none; }
        .summary-row.total { font-size: 18px; font-weight: bold; margin-top: 20px; padding-top: 20px; border-top: 2px solid #333; color: #4CAF50; }

        /* Place Order Button */
        .place-order-btn { width: 100%; padding: 16px; background: #4CAF50; color: white; border: none; border-radius: 8px; font-size: 16px; font-weight: bold; cursor: pointer; display: flex; align-items: center; justify-content: center; gap: 10px; transition: background 0.3s; margin-top: 20px; }
        .place-order-btn:hover { background: #43a047; }
        .place-order-btn:disabled { background: #333; cursor: not-allowed; }

        /* Terms */
        .terms { display: flex; align-items: center; gap: 10px; margin: 20px 0; font-size: 14px; color: #ccc; }
        .terms a { color: #4CAF50; text-decoration: none; }
        .terms a:hover { text-decoration: underline; }

        /* Security Badge */
        .security-badge { display: flex; align-items: center; justify-content: center; gap: 10px; margin-top: 20px; padding-top: 20px; border-top: 1px solid #333; color: #ccc; font-size: 14px; }
        .security-badge i { color: #4CAF50; }

        /* Loader */
        .loader { display: none; width: 20px; height: 20px; border: 3px solid rgba(255,255,255,0.3); border-radius: 50%; border-top-color: white; animation: spin 1s ease-in-out infinite; }
        @keyframes spin { to { transform: rotate(360deg); } }
    </style>
</head>
<body>

<!-- Include your Wishlist-style header/navbar -->
<%@ include file="header.jsp" %>
<div class="header-space"></div>

<div class="checkout-container">

    

    <!-- Checkout Form + Order Summary -->
    <form class="checkout-content" action="PlaceOrderServlet" method="post" id="checkoutForm">

        <!-- Left Column: Shipping + Payment -->
        <div class="checkout-form">
            <h2 class="form-title"><i class="fas fa-shipping-fast"></i> Shipping Details</h2>
            <div class="form-grid">
                <div class="form-group">
                    <label>Full Name *</label>
                    <input type="text" name="shipping_name" required value="<%= user.getName() != null ? user.getName() : "" %>">
                </div>
                <div class="form-group">
                    <label>Phone Number *</label>
                    <input type="tel" name="shipping_contact" required value="<%= user.getContact() != null ? user.getContact() : "" %>">
                </div>
                <div class="form-group full-width">
                    <label>Email Address *</label>
                    <input type="email" name="shipping_email" required value="<%= user.getEmail() != null ? user.getEmail() : "" %>">
                </div>
                <div class="form-group full-width">
                    <label>Full Address *</label>
                    <textarea name="shipping_address" rows="3" required placeholder="Street address..."><%= user.getAddress() != null ? user.getAddress() : "" %></textarea>
                </div>
                <div class="form-group">
                    <label>City *</label>
                    <input type="text" name="shipping_city" required value="<%= user.getCity() != null ? user.getCity() : "" %>">
                </div>
                <div class="form-group">
    <label>State *</label>
    		<input type="text" value="<%= user.getState() %>">
	</div>

                <label>ZIP Code *</label>
<input type="text" name="shipping_pincode" value="<%= user.getPincode() %>" required>

<label>Country *</label>
<input type="text" name="shipping_country" value="<%= user.getCountry() %>" required>

            </div>

            <h2 class="form-title" style="margin-top:30px">
            <i class="fas fa-credit-card"></i> Payment Method</h2>
            <div class="form-grid">
                <div class="form-group">
                    <label>Payment Option *</label>
                    <select name="payment_method" required onchange="toggleCardDetails(this.value)">
                        <option value="COD" selected>Cash on Delivery</option>
                  <!--       <option value="CARD">Credit/Debit Card</option>
                        <option value="UPI">UPI</option> -->
                    </select>
                </div>
            <!--    <div id="cardDetails" style="display:none; grid-column: span 2;">
                    <div class="form-grid">
                        <div class="form-group full-width">
                            <label>Card Number *</label>
                            <input type="text" name="cardNumber" placeholder="1234 5678 9012 3456" maxlength="19">
                        </div>
                        <div class="form-group">
                            <label>Expiry Date *</label>
                            <input type="month" name="expiryDate">
                        </div>
                        <div class="form-group">
                            <label>CVV *</label>
                            <input type="password" name="cvv" placeholder="123" maxlength="3">
                        </div>
                        <div class="form-group full-width">
                            <label>Name on Card *</label>
                            <input type="text" name="cardName" placeholder="<%= user.getName() %>">
                        </div>
                    </div>
                </div>
                -->  
            </div>

            <!-- Hidden Fields -->
            <input type="hidden" name="subtotal" value="<%= subtotal %>">
            <input type="hidden" name="tax" value="<%= tax %>">
            <input type="hidden" name="shipping" value="<%= shipping %>">
            <input type="hidden" name="total" value="<%= total %>">
            <input type="hidden" name="userId" value="<%= user.getId() %>">

            <!-- Terms -->
            <div class="terms">
                <input type="checkbox" id="terms" name="terms" required>
                <p>Confirm this Delivery address or to change</p>
            </div>
        </div>

        <!-- Right Column: Order Summary -->
        <div class="order-summary">
            <h2 class="summary-title"><i class="fas fa-receipt"></i> Order Summary</h2>
            <div class="summary-row"><span>Subtotal</span><span>$<%= String.format("%.2f", subtotal) %></span></div>
            <div class="summary-row"><span>Shipping</span><span>$<%= String.format("%.2f", shipping) %></span></div>
            <div class="summary-row"><span>Tax</span><span>$<%= String.format("%.2f", tax) %></span></div>
            <div class="summary-row total"><span>Total Amount</span><span>$<%= String.format("%.2f", total) %></span></div>

            <button type="submit" class="place-order-btn" id="placeOrderBtn">
                <span>Place Order</span>
                <div class="loader" id="orderLoader"></div>
            </button>

            <div class="security-badge">
                <i class="fas fa-shield-alt"></i>
                <span>Secure Checkout • 256-bit SSL Encryption</span>
            </div>
        </div>
    </form>
</div>

<script>
<!-- function toggleCardDetails(paymentMethod) {
    const cardDetails = document.getElementById('cardDetails');
    const cardInputs = cardDetails.querySelectorAll('input');
    if(paymentMethod === 'CARD') {
        cardDetails.style.display = 'block';
        cardInputs.forEach(i=>i.required=true);
    } else {
        cardDetails.style.display = 'none';
        cardInputs.forEach(i=>{ i.required=false; i.value=''; });
    }
}
-->

// Simple form loader
document.getElementById('checkoutForm').addEventListener('submit', function(e){
    const terms = document.getElementById('terms');
    if(!terms.checked){ e.preventDefault(); alert('Agree to Terms & Conditions'); return; }
    const btn = document.getElementById('placeOrderBtn');
    const loader = document.getElementById('orderLoader');
    btn.innerHTML='<span>Processing...</span>'; loader.style.display='inline-block'; btn.disabled=true;
});
</script>

</body>
</html>
