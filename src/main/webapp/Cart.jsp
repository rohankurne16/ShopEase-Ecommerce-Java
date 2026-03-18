<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.TreckTrack.bin.Product"%>
<%@page import="java.util.ArrayList"%>
<%@ page import="com.TreckTrack.Dao.AddToCartDAO"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="com.TreckTrack.bin.Product"%>

<!DOCTYPE html>
<html>
<head>
    <title>My Cart - TrekTrack</title>
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #1c1c24;
            color: #fff;
        }
        
        .dashboard {
            padding: 20px 40px;
            display: flex;
            flex-direction: column;
            gap: 30px;
            flex-wrap: wrap;
            justify-content: center;
            position: relative;
            z-index: 1;
            margin-top: 0;
            transition: all 0.4s;
            min-height: 100vh;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }
        
        /* Cart Header */
        .cart-header {
            background: linear-gradient(135deg, #262632 0%, #1c1c24 100%);
            padding: 30px 40px;
            border-radius: 15px;
            margin-bottom: 30px;
            border: 1px solid #33333d;
            box-shadow: 0 5px 20px rgba(0,0,0,0.3);
        }
        
        .header-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
        }
        
        .header-left {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .cart-icon {
            font-size: 2.5em;
            color: #4CAF50;
        }
        
        .header-text h1 {
            color: #fff;
            margin: 0;
            font-size: 2em;
            font-weight: 600;
        }
        
        .header-text p {
            color: #aaa;
            margin: 5px 0 0 0;
            font-size: 1em;
        }
        
        .cart-actions {
            display: flex;
            gap: 15px;
        }
        
        .cart-btn {
            padding: 10px 20px;
            background: #33333d;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .cart-btn:hover {
            background: #4CAF50;
            color: #000;
        }
        
        /* Page Header */
        .page-header {
            text-align: center;
            margin-bottom: 40px;
            padding: 20px 0;
        }
        
        .page-title {
            color: #4CAF50;
            font-size: 2.5em;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }
        
        .page-title i {
            font-size: 1.2em;
        }
        
        .cart-count {
            color: #ccc;
            font-size: 1.2em;
            background: #262632;
            padding: 8px 20px;
            border-radius: 20px;
            display: inline-block;
            margin-top: 10px;
        }
        
        /* Cart Layout */
        .cart-content {
            display: flex;
            gap: 30px;
            margin-bottom: 50px;
        }
        
        /* Items Section */
        .items-section {
            flex: 3;
            background: #262632;
            border-radius: 15px;
            padding: 25px;
            border: 1px solid #33333d;
        }
        
        .items-section h2 {
            color: #fff;
            margin-bottom: 20px;
            font-size: 1.5em;
            border-bottom: 2px solid #4CAF50;
            padding-bottom: 10px;
        }
        
        /* Cart Item */
        .cart-item {
            background: #1c1c24;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            display: flex;
            gap: 20px;
            align-items: center;
            border: 1px solid #33333d;
            transition: all 0.3s ease;
        }
        
        .cart-item:hover {
            border-color: #4CAF50;
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.1);
        }
        
        .item-image {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #33333d;
        }
        
        .item-details {
            flex: 1;
        }
        
        .item-details h3 {
            color: #fff;
            font-size: 1.1em;
            margin: 0 0 8px 0;
            font-weight: 600;
        }
        
        .item-price {
            color: #4CAF50;
            font-size: 1.3em;
            font-weight: bold;
            margin: 8px 0;
        }
        
        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 10px;
        }
        
        .quantity-btn {
            width: 32px;
            height: 32px;
            background: #33333d;
            border: none;
            color: #fff;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1em;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background 0.3s ease;
        }
        
        .quantity-btn:hover {
            background: #4CAF50;
            color: #000;
        }
        
        .quantity-input {
            width: 50px;
            height: 32px;
            text-align: center;
            background: transparent;
            border: 1px solid #444;
            color: white;
            font-size: 1em;
            border-radius: 5px;
        }
        
        .item-actions {
            display: flex;
            align-items: center;
        }
        
        .remove-btn {
            background: transparent;
            border: none;
            color: #ff4444;
            cursor: pointer;
            font-size: 1.2em;
            padding: 8px;
            border-radius: 5px;
            transition: all 0.3s ease;
        }
        
        .remove-btn:hover {
            background: rgba(255, 68, 68, 0.1);
            transform: scale(1.1);
        }
        
        /* Summary Section */
        .summary-section {
            flex: 1;
            position: sticky;
            top: 20px;
        }
        
        .summary-card {
            background: #262632;
            border-radius: 15px;
            padding: 25px;
            border: 1px solid #33333d;
            box-shadow: 0 5px 20px rgba(0,0,0,0.3);
        }
        
        .summary-card h3 {
            color: #fff;
            margin-bottom: 20px;
            font-size: 1.3em;
            border-bottom: 2px solid #4CAF50;
            padding-bottom: 10px;
        }
        
        .price-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            padding: 8px 0;
            border-bottom: 1px solid #33333d;
        }
        
        .price-row:last-child {
            border-bottom: none;
        }
        
        .price-row.total {
            font-weight: bold;
            font-size: 1.2em;
            margin-top: 10px;
            border-top: 2px solid #33333d;
            padding-top: 15px;
        }
        
        .checkout-btn {
            width: 100%;
            padding: 15px;
            background: #4CAF50;
            color: #000;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 20px;
            font-size: 1.1em;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        
        .checkout-btn:hover {
            background: #43a047;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.3);
        }
        
        /* Empty Cart State */
        .empty-cart {
            text-align: center;
            padding: 60px 40px;
            background: #262632;
            border-radius: 15px;
            margin: 50px 0;
            border: 1px solid #33333d;
        }
        
        .empty-cart i {
            font-size: 5em;
            color: #4CAF50;
            margin-bottom: 20px;
        }
        
        .empty-cart h3 {
            color: #fff;
            margin-bottom: 20px;
            font-size: 2.5em;
            font-weight: 600;
        }
        
        .empty-cart p {
            color: #aaa;
            margin-bottom: 30px;
            font-size: 1.2em;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.6;
        }
        
        .shop-btn {
            display: inline-block;
            padding: 15px 30px;
            background: #4CAF50;
            color: #000;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            margin-top: 20px;
            transition: all 0.3s ease;
            font-size: 1.1em;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }
        
        .shop-btn:hover {
            background: #43a047;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.3);
        }
        
        /* Back Button */
        .back-section {
            text-align: center;
            margin: 40px 0;
        }
        
        .back-btn {
            display: inline-block;
            padding: 12px 25px;
            background: #4CAF50;
            color: #000;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: all 0.3s ease;
            font-size: 1em;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .back-btn:hover {
            background: #43a047;
            transform: translateX(-5px);
        }
        
        /* Responsive Design */
        @media (max-width: 992px) {
            .cart-content {
                flex-direction: column;
            }
            
            .summary-section {
                position: static;
            }
        }
        
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .header-left {
                justify-content: center;
            }
            
            .cart-item {
                flex-direction: column;
                text-align: center;
                gap: 15px;
            }
            
            .item-actions {
                width: 100%;
                justify-content: center;
            }
            
            .quantity-controls {
                justify-content: center;
            }
            
            .dashboard {
                padding: 20px;
            }
        }
        
        @media (max-width: 480px) {
            .page-title {
                font-size: 2em;
            }
            
            .empty-cart h3 {
                font-size: 2em;
            }
            
            .cart-header {
                padding: 20px;
            }
        }
    </style>
</head>

<body>

<%@ include file="header.jsp" %>

<div class="dashboard">
<%

    AddToCartDAO dao = new AddToCartDAO();
	Trekker t = (Trekker)session.getAttribute("loggeduser"); 
    int userId = t.getId();
    
    ArrayList<Product> cartItems = dao.add(userId); 


    double subtotal = 0.0;
    double shipping = 5.0;
    double tax = 0.0;
    double grandTotal = 0.0;

    if (cartItems != null ) {

       
    	for (Product p : cartItems) {
    	    subtotal += p.getSelectedVariant().getPrice() * p.getQuantity();
    	}
        tax = subtotal * 0.08;
        grandTotal = subtotal + shipping + tax;
%>

    <!-- Cart Header -->
    <div class="cart-header">
        <div class="header-content">
            <div class="header-left">
                <div class="cart-icon"><i class="fas fa-shopping-cart"></i></div>
                <div class="header-text">
                    <h1>My Shopping Cart</h1>
                    <p>Review and checkout your items</p>
                </div>
            </div>
            <div class="cart-actions">
                <button class="cart-btn" onclick="shareCart()">
                    <i class="fas fa-share-alt"></i> Share
                </button>
                <button class="cart-btn" onclick="clearCart()">
                    <i class="fas fa-trash"></i> Clear All
                </button>
            </div>
        </div>
    </div>

    <!-- Page Header -->
    <div class="page-header">
        <div class="page-title">
            <i class="fas fa-shopping-cart"></i> Your Items
        </div>
        <div class="cart-count">
            <%= cartItems.size() %> <%= cartItems.size() == 1 ? "item" : "items" %> in cart
        </div>
    </div>

    <!-- Cart Content -->
    <div class="cart-content">
        <!-- Items Section -->
        <div class="items-section">
            <h2>Cart Items (<%= cartItems.size() %>)</h2>

            <% for (Product p : cartItems) {
                String imageName = p.getImage();
                if (imageName != null && imageName.contains("\\")) {
                    imageName = imageName.substring(imageName.lastIndexOf("\\") + 1);
                }
            %>
            <div class="cart-item" data-id="<%= p.getId() %>">
                <img src="<%= request.getContextPath() %>/images/<%= imageName %>" 
                     alt="<%= p.getName() %>" 
                     class="item-image"
                     onerror="this.src='<%= request.getContextPath() %>/images/placeholder.jpg';">
                <div class="item-details">
                    <h3><%= p.getName() %></h3>
                    	 <div style="color:#aaa; font-size:0.95em;">
						    Color: <%= p.getSelectedVariant().getColor() %> | 
						    Size: <%= p.getSelectedVariant().getSize() %>
						</div>


    <div class="item-price" data-price="<%= p.getSelectedVariant().getPrice() %>">
        $<span class="item-total">
           <%= String.format("%.2f", p.getSelectedVariant().getPrice() * p.getQuantity())%>
        </span>
    </div>
                    
                    
                 
                    <div class="quantity-controls">
                        <form action="DecreaseQtyServlet" method="get">
    <button type="submit" class="quantity-btn" <%= p.getQuantity() <= 1 ? "disabled" : "" %>>
        <i class="fas fa-minus"></i>
    </button>
    <input type="hidden" name="minus" value="<%= p.getSelectedVariant().getVariantId() %>">
</form>
                        
                        
                        <input type="number" class="quantity-input" value="<%= p.getQuantity() %>" min="1" readonly>
                       <form action="IncreaseQtyServlet" method="get"> 
                       		<button class="quantity-btn" >
                       			<i class="fas fa-plus"></i>
                       		</button>
                       		<input type="hidden" name="plus" value="<%= p.getSelectedVariant().getVariantId() %>">

                       </form>
                    </div>
                </div>
                <div class="item-actions">
                   <button class="remove-btn" onclick="removeItem(this, <%= p.getSelectedVariant().getVariantId() %>)">
                   
        <i class="fas fa-trash"></i>
    </button>
                </div>
            </div>
            <% } %>
        </div>

        <!-- Summary Section -->
        <div class="summary-section">
            <div class="summary-card">
                <h3>Order Summary</h3>
                <div class="price-row">
                    <span>Subtotal (<%= cartItems.size() %> items)</span>
                    <span id="subtotal">$<%= String.format("%.2f", subtotal) %></span>
                </div>
                <div class="price-row">
                    <span>Shipping</span>
                    <span id="shipping">$<%= String.format("%.2f", shipping) %></span>
                </div>
                <div class="price-row">
                    <span>Tax (8%)</span>
                    <span id="tax">$<%= String.format("%.2f", tax) %></span>
                </div>
                <div class="price-row total">
                    <span>Total Amount</span>
                    <span id="grandTotal">$<%= String.format("%.2f", grandTotal) %></span>
                </div>

                <form action="CheckoutServlet" method="post" onsubmit="return prepareCheckout()">
                    <input type="hidden" id="checkoutSubtotal" name="subtotal" value="<%= String.format("%.2f", subtotal) %>">
                    <input type="hidden" id="checkoutTax" name="tax" value="<%= String.format("%.2f", tax) %>">
                    <input type="hidden" id="checkoutShipping" name="shipping" value="<%= String.format("%.2f", shipping) %>">
                    <input type="hidden" id="checkoutTotal" name="total" value="<%= String.format("%.2f", grandTotal) %>">
                    <button type="submit" class="checkout-btn"><i class="fas fa-lock"></i> Proceed to Checkout</button>
                </form>

                <div class="back-section">
                    <a href="LoginPage.jsp" class="back-btn"><i class="fas fa-arrow-left"></i> Continue Shopping</a>
                 </div>
            </div>
        </div>
    </div>

<% 
    } else { 
%>
    <!-- EMPTY CART HTML -->
    <div class="empty-cart">
        <i class="fas fa-shopping-cart"></i>
        <h3>Your Cart is Empty</h3>
        <p>Looks like you haven't added any items to your cart yet. Start shopping to find amazing products!</p>
        <a href="LoginPage.jsp" class="shop-btn"><i class="fas fa-shopping-bag"></i> Start Shopping</a>
    </div>
<% } %>

</div>

<script>


function updateSummary() {
    let subtotal = 0;
    let itemCount = 0;

    document.querySelectorAll(".cart-item").forEach(item => {
        const qty = parseInt(item.querySelector(".quantity-input").value);
        const unitPrice = parseFloat(item.querySelector(".item-price").dataset.price);
        subtotal += unitPrice * qty;
        itemCount += qty;
    });

    const shipping = 5;
    const tax = subtotal * 0.08;
    const total = subtotal + shipping + tax;

    document.getElementById("subtotal").innerText = "$" + subtotal.toFixed(2);
    document.getElementById("tax").innerText = "$" + tax.toFixed(2);
    document.getElementById("grandTotal").innerText = "$" + total.toFixed(2);

    document.getElementById("checkoutSubtotal").value = subtotal.toFixed(2);
    document.getElementById("checkoutTax").value = tax.toFixed(2);
    document.getElementById("checkoutTotal").value = total.toFixed(2);
}

function removeItem(btn, variantId) {
    if (!confirm("Are you sure you want to remove this item from your cart?")) return;

    const cartItem = btn.closest(".cart-item");
    
    // Visual feedback
    cartItem.style.opacity = "0";
    cartItem.style.transform = "translateX(-20px)";
    
    setTimeout(() => {
        // Send request to server
        window.location.href = "RemoveCartServlet?variant_id=" + variantId;
    }, 300);
}

function prepareCheckout() {
    const subtotal = document.getElementById("subtotal").innerText.replace("$", "");
    const tax = document.getElementById("tax").innerText.replace("$", "");
    const total = document.getElementById("grandTotal").innerText.replace("$", "");

    document.getElementById("checkoutSubtotal").value = subtotal;
    document.getElementById("checkoutTax").value = tax;
    document.getElementById("checkoutTotal").value = total;

    return true;
}

function shareCart() {
    if (document.querySelectorAll('.cart-item').length === 0) {
        alert('Your cart is empty! Add some items to share.');
        return;
    }
    alert('Share feature coming soon! You will be able to share your cart with others.');
}

function clearCart() {
    if (document.querySelectorAll('.cart-item').length === 0) {
        alert('Your cart is already empty!');
        return;
    }
    
    if (confirm('Are you sure you want to clear your entire cart?')) {
        window.location.href = 'ClearCartServlet';
    }
}
</script>

</body>
</html>
