<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.TreckTrack.bin.Product" %>
<%@ page import="com.TreckTrack.bin.Product_Variant" %>
<%@ page import="com.TreckTrack.bin.Product_images" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>TrekTrack | Product Details</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { font-family: Arial; background:#1c1c24; color:#fff; margin:0; padding:0; }
        .dashboard { padding:20px; }
        .product-container { max-width:1200px; margin:0 auto; background:#262632; border-radius:10px; padding:20px; }
        .breadcrumb a { color:#4CAF50; text-decoration:none; }
        .breadcrumb span { color:#aaa; margin:0 5px; }
        .product-layout { display:flex; gap:30px; flex-wrap:wrap; }
        .image-section { flex:1; min-width:300px; }
        .main-image-container { border:1px solid #333; border-radius:8px; padding:10px; text-align:center; height:400px; display:flex; align-items:center; justify-content:center; background:#1c1c24; }
        .main-image { max-width:100%; max-height:100%; object-fit:contain; }
        .thumbnail-container { display:flex; gap:10px; margin-top:10px; overflow-x:auto; padding-bottom:5px; }
        .thumbnail { width:80px; height:80px; object-fit:cover; border:2px solid #333; border-radius:5px; cursor:pointer; transition:all 0.3s; }
        .thumbnail:hover { border-color:#4CAF50; }
        .thumbnail.active { border-color:#4CAF50; box-shadow:0 0 10px rgba(76,175,80,0.3); }
        .details-section { flex:1.5; min-width:300px; }
        .product-title { font-size:28px; margin-bottom:10px; }
        .product-category { color:#4CAF50; margin-bottom:20px; }
        .price-section { margin:20px 0; padding:15px; background:#1c1c24; border-radius:8px; border:1px solid #333; }
        .current-price { font-size:28px; font-weight:700; color:#4CAF50; }
        .original-price { font-size:18px; text-decoration:line-through; color:#aaa; margin-left:10px; }
        .discount-percent { background:#4CAF50; color:#000; padding:5px 10px; border-radius:5px; margin-left:10px; font-weight:700; }
        .stock-status { margin:15px 0; padding:10px; border-radius:6px; display:flex; align-items:center; gap:10px; }
        .stock-status.in-stock { background:rgba(76,175,80,0.1); border-left:4px solid #4CAF50; }
        .stock-status.out-of-stock { background:rgba(255,68,68,0.1); border-left:4px solid #ff4444; }
        
        .variants-section { margin:20px 0; }
        .variant-group { margin-bottom:20px; }
        .variant-group > div { margin-bottom:10px; font-weight:600; color:#aaa; }
        .variant-buttons { display:flex; flex-wrap:wrap; gap:10px; }
        .variant-btn { padding:12px 20px; border:2px solid #333; border-radius:8px; cursor:pointer; background:#1c1c24; color:#fff; font-weight:500; transition:all 0.3s; }
        .variant-btn:hover:not(.out-of-stock):not(.disabled) { border-color:#4CAF50; background:#2a2a36; }
        .variant-btn.active { background:#4CAF50; color:#000; border-color:#4CAF50; font-weight:600; }
        .variant-btn.out-of-stock { opacity:0.5; cursor:not-allowed; border-color:#666; background:#2a2a36; position:relative; }
        .variant-btn.out-of-stock::after { content: "Out of Stock"; font-size:10px; display:block; color:#ff4444; }
        .variant-btn.disabled { opacity:0.3; cursor:not-allowed; border-color:#444; }
        
        .action-buttons { margin-top:30px; }
        .action-btn { padding:15px 30px; border:none; border-radius:8px; cursor:pointer; font-weight:600; font-size:16px; transition:all 0.3s; width:100%; }
        .btn-add-to-cart { background:#4CAF50; color:#000; }
        .btn-add-to-cart:hover:not(:disabled) { background:#45a049; transform:translateY(-2px); box-shadow:0 5px 15px rgba(76,175,80,0.3); }
        .btn-add-to-cart:disabled { background:#666; cursor:not-allowed; opacity:0.5; }
        
        .selected-variant-info { background:#1c1c24; padding:15px; border-radius:8px; margin-top:15px; border:1px solid #333; }
        .info-row { display:flex; justify-content:space-between; margin-bottom:8px; }
        .info-label { color:#aaa; }
        .info-value { color:#4CAF50; font-weight:600; }
        
        .message { padding:10px; border-radius:5px; margin-bottom:15px; display:none; }
        .message.error { background:rgba(255,68,68,0.1); border-left:4px solid #ff4444; color:#ff4444; }
        .message.success { background:rgba(76,175,80,0.1); border-left:4px solid #4CAF50; color:#4CAF50; }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="dashboard">
    <div class="product-container">
        <%
            Product productDetails = (Product) request.getAttribute("productDetails");
            if (productDetails != null) {
                List<Product_Variant> variants = productDetails.getVariants();
                
                // Organize variants by size and color for better selection logic
                Map<String, List<Product_Variant>> variantsBySize = new HashMap<>();
                Map<String, List<Product_Variant>> variantsByColor = new HashMap<>();
                Map<String, Product_Variant> variantMap = new HashMap<>();
                
                List<String> uniqueSizes = new ArrayList<>();
                List<String> uniqueColors = new ArrayList<>();
                
                if (variants != null) {
                    for (Product_Variant v : variants) {
                        variantMap.put(v.getSize() + "_" + v.getColor(), v);
                        
                        // Group by size
                        if (!variantsBySize.containsKey(v.getSize())) {
                            variantsBySize.put(v.getSize(), new ArrayList<>());
                            uniqueSizes.add(v.getSize());
                        }
                        variantsBySize.get(v.getSize()).add(v);
                        
                        // Group by color
                        if (!variantsByColor.containsKey(v.getColor())) {
                            variantsByColor.put(v.getColor(), new ArrayList<>());
                            uniqueColors.add(v.getColor());
                        }
                        variantsByColor.get(v.getColor()).add(v);
                    }
                }
        %>

        <!-- Breadcrumb -->
        <div class="breadcrumb">
            <a href="LoginPage.jsp"><i class="fas fa-home"></i> Home</a>
            <span>&gt;</span>
            <span><%= productDetails.getName() %></span>
        </div>

        <!-- Message Display -->
        <div id="messageBox" class="message"></div>

        <div class="product-layout">
            <!-- Image Section -->
            <div class="image-section">
                <div class="main-image-container">
                    <img id="mainImage"
                         class="main-image"
                         src="<%= request.getContextPath() + "/images/" + productDetails.getImage() %>"
                         alt="<%= productDetails.getName() %>"
                         onerror="this.src='<%= request.getContextPath() + "/images/placeholder.jpg" %>'">
                </div>

                <!-- Thumbnails -->
                <div class="thumbnail-container" id="thumbnails">
                    <% if (variants != null) {
                           boolean firstThumbnail = true;
                           for (Product_Variant v : variants) {
                               if (v.getImages() != null) {
                                   for (Product_images img : v.getImages()) { %>
                                       <img class="thumbnail <%= firstThumbnail ? "active" : "" %>"
                                            src="<%= request.getContextPath() + "/" + img.getImageUrl() %>"
                                            alt="<%= productDetails.getName() %>"
                                            onclick="changeImage(this)"
                                            onerror="this.src='<%= request.getContextPath() + "/images/placeholder.jpg" %>'">
                           <%         firstThumbnail = false;
                                   }
                               }
                           }
                       } %>
                </div>
            </div>

            <!-- Details Section -->
            <div class="details-section">
                <h1 class="product-title"><%= productDetails.getName() %></h1>
                <div class="product-category"><i class="fas fa-tag"></i> <%= productDetails.getCategory() %></div>

                <!-- Price Section -->
                <div class="price-section" id="priceSection">
                    <%
                        double basePrice = (variants != null && !variants.isEmpty()) ? variants.get(0).getPrice() : productDetails.getPrice();
                        double originalPrice = basePrice * 1.5;
                        int discountPercent = (int) Math.round(((originalPrice - basePrice)/originalPrice) * 100);
                    %>
                    <span class="current-price" id="currentPrice">₹<%= String.format("%.2f", basePrice) %></span>
                    <span class="original-price" id="originalPrice">₹<%= String.format("%.2f", originalPrice) %></span>
                    <span class="discount-percent" id="discountPercent"><%= discountPercent %>% OFF</span>
                </div>

                <!-- Stock Status -->
                <div class="stock-status" id="stockStatus">
                    <i class="fas fa-check-circle"></i>
                    <span id="stockText">Select a variant to check availability</span>
                </div>

                <!-- Variants Selection -->
                <% if (variants != null && !variants.isEmpty()) { %>
                <div class="variants-section">
                    <!-- Size Selection -->
                    <div class="variant-group">
                        <div><i class="fas fa-ruler"></i> Select Size:</div>
                        <div class="variant-buttons" id="sizeButtons">
                            <% for (String size : uniqueSizes) { 
                                   boolean hasStock = false;
                                   for (Product_Variant v : variantsBySize.get(size)) {
                                       if (v.getStock() > 0) {
                                           hasStock = true;
                                           break;
                                       }
                                   }
                                   String outOfStockClass = !hasStock ? "out-of-stock" : "";
                            %>
                            <button class="variant-btn size-btn <%= outOfStockClass %>" 
                                    data-size="<%= size %>"
                                    onclick="selectSize('<%= size %>')">
                                <%= size %>
                            </button>
                            <% } %>
                        </div>
                    </div>

                    <!-- Color Selection -->
                    <div class="variant-group">
                        <div><i class="fas fa-palette"></i> Select Color:</div>
                        <div class="variant-buttons" id="colorButtons">
                            <% for (String color : uniqueColors) { 
                                   boolean hasStock = false;
                                   for (Product_Variant v : variantsByColor.get(color)) {
                                       if (v.getStock() > 0) {
                                           hasStock = true;
                                           break;
                                       }
                                   }
                                   String outOfStockClass = !hasStock ? "out-of-stock" : "";
                            %>
                            <button class="variant-btn color-btn <%= outOfStockClass %>" 
                                    data-color="<%= color %>"
                                    onclick="selectColor('<%= color %>')">
                                <%= color %>
                            </button>
                            <% } %>
                        </div>
                    </div>
                </div>

                <!-- Selected Variant Info -->
                <div class="selected-variant-info" id="selectedVariantInfo" style="display:none;">
                    <div class="info-row">
                        <span class="info-label">Selected:</span>
                        <span class="info-value" id="selectedSize"></span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Color:</span>
                        <span class="info-value" id="selectedColor"></span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Available Stock:</span>
                        <span class="info-value" id="selectedStock"></span>
                    </div>
                </div>

                <!-- Add to Cart -->
                <div class="action-buttons">
                    <form action="AddCartServlet" method="post" id="addToCartForm">
                        <input type="hidden" name="productId" value="<%= productDetails.getId() %>">
                        <input type="hidden" name="variantId" id="variantIdInput">
                        <input type="hidden" name="size" id="sizeInput">
                        <input type="hidden" name="color" id="colorInput">
                        <input type="hidden" name="stock" id="stockInput">
                        <input type="hidden" name="price" id="priceInput">
                        <button type="submit" class="action-btn btn-add-to-cart" id="addToCartBtn" disabled>
                            <span id="addToCartText">Select Size & Color</span>
                        </button>
                    </form>
                </div>
                <% } %>
            </div>
        </div>

        <script>
            // Data from server
            const variants = [
                <% if (variants != null) {
                    for (int i = 0; i < variants.size(); i++) {
                        Product_Variant v = variants.get(i); %>
                        {
                            variantId: '<%= v.getVariantId() %>',
                            size: '<%= v.getSize() %>',
                            color: '<%= v.getColor() %>',
                            stock: <%= v.getStock() %>,
                            price: <%= v.getPrice() %>
                        }<%= (i < variants.size() - 1) ? "," : "" %>
                <% }
                } %>
            ];

            let selectedSize = null;
            let selectedColor = null;
            let currentVariant = null;

            // Function to update available options based on selections
            function updateAvailableOptions() {
                // Reset all buttons to enabled state first
                document.querySelectorAll('.size-btn').forEach(btn => {
                    btn.classList.remove('disabled');
                    btn.disabled = false;
                });
                
                document.querySelectorAll('.color-btn').forEach(btn => {
                    btn.classList.remove('disabled');
                    btn.disabled = false;
                });

                // If size is selected, filter available colors
                if (selectedSize) {
                    const availableColors = variants
                        .filter(v => v.size === selectedSize && v.stock > 0)
                        .map(v => v.color);

                    document.querySelectorAll('.color-btn').forEach(btn => {
                        const color = btn.dataset.color;
                        if (!availableColors.includes(color)) {
                            btn.classList.add('disabled');
                            btn.disabled = true;
                        }
                    });
                }

                // If color is selected, filter available sizes
                if (selectedColor) {
                    const availableSizes = variants
                        .filter(v => v.color === selectedColor && v.stock > 0)
                        .map(v => v.size);

                    document.querySelectorAll('.size-btn').forEach(btn => {
                        const size = btn.dataset.size;
                        if (!availableSizes.includes(size)) {
                            btn.classList.add('disabled');
                            btn.disabled = true;
                        }
                    });
                }

                // Check if we have a complete selection
                if (selectedSize && selectedColor) {
                    currentVariant = variants.find(v => 
                        v.size === selectedSize && v.color === selectedColor
                    );

                    if (currentVariant) {
                        updateSelectedVariantInfo();
                    } else {
                        // This combination doesn't exist
                        showMessage('This combination is not available', 'error');
                        resetSelection();
                    }
                }
            }

            function selectSize(size) {
                selectedSize = size;
                
                // Update UI
                document.querySelectorAll('.size-btn').forEach(btn => {
                    if (btn.dataset.size === size) {
                        btn.classList.add('active');
                    } else {
                        btn.classList.remove('active');
                    }
                });

                // If color was previously selected, check if combination exists
                if (selectedColor) {
                    const variant = variants.find(v => 
                        v.size === selectedSize && v.color === selectedColor
                    );
                    
                    if (!variant) {
                        // Reset color selection if combination doesn't exist
                        selectedColor = null;
                        document.querySelectorAll('.color-btn').forEach(btn => {
                            btn.classList.remove('active');
                        });
                    }
                }

                updateAvailableOptions();
                
                if (selectedSize && selectedColor) {
                    checkVariantAndUpdate();
                }
            }

            function selectColor(color) {
                selectedColor = color;
                
                // Update UI
                document.querySelectorAll('.color-btn').forEach(btn => {
                    if (btn.dataset.color === color) {
                        btn.classList.add('active');
                    } else {
                        btn.classList.remove('active');
                    }
                });

                // If size was previously selected, check if combination exists
                if (selectedSize) {
                    const variant = variants.find(v => 
                        v.size === selectedSize && v.color === selectedColor
                    );
                    
                    if (!variant) {
                        // Reset size selection if combination doesn't exist
                        selectedSize = null;
                        document.querySelectorAll('.size-btn').forEach(btn => {
                            btn.classList.remove('active');
                        });
                    }
                }

                updateAvailableOptions();
                
                if (selectedSize && selectedColor) {
                    checkVariantAndUpdate();
                }
            }

            function checkVariantAndUpdate() {
                currentVariant = variants.find(v => 
                    v.size === selectedSize && v.color === selectedColor
                );

                if (currentVariant) {
                    updateSelectedVariantInfo();
                } else {
                    showMessage('Selected combination is not available', 'error');
                }
            }

            function updateSelectedVariantInfo() {
                if (!currentVariant) return;

                // Update form inputs
                document.getElementById('variantIdInput').value = currentVariant.variantId;
                document.getElementById('sizeInput').value = currentVariant.size;
                document.getElementById('colorInput').value = currentVariant.color;
                document.getElementById('stockInput').value = currentVariant.stock;
                document.getElementById('priceInput').value = currentVariant.price;

                // Update price display
                document.getElementById('currentPrice').textContent = '₹' + currentVariant.price.toFixed(2);
                const originalPrice = (currentVariant.price * 1.5).toFixed(2);
                document.getElementById('originalPrice').textContent = '₹' + originalPrice;
                const discount = Math.round(((currentVariant.price * 1.5 - currentVariant.price) / (currentVariant.price * 1.5)) * 100);
                document.getElementById('discountPercent').textContent = discount + '% OFF';

                // Update stock status
                const stockStatus = document.getElementById('stockStatus');
                const stockText = document.getElementById('stockText');
                
                if (currentVariant.stock > 0) {
                    stockStatus.className = 'stock-status in-stock';
                    stockStatus.innerHTML = '<i class="fas fa-check-circle"></i><span>In Stock (' + currentVariant.stock + ' available)</span>';
                } else {
                    stockStatus.className = 'stock-status out-of-stock';
                    stockStatus.innerHTML = '<i class="fas fa-times-circle"></i><span>Out of Stock</span>';
                }

                // Update selected variant info display
                document.getElementById('selectedVariantInfo').style.display = 'block';
                document.getElementById('selectedSize').textContent = currentVariant.size;
                document.getElementById('selectedColor').textContent = currentVariant.color;
                document.getElementById('selectedStock').textContent = currentVariant.stock;

                // Update add to cart button
                const addBtn = document.getElementById('addToCartBtn');
                const addText = document.getElementById('addToCartText');
                
                if (currentVariant.stock > 0) {
                    addBtn.disabled = false;
                    addText.innerHTML = '<i class="fas fa-shopping-cart"></i> Add to Cart - ₹' + currentVariant.price.toFixed(2);
                } else {
                    addBtn.disabled = true;
                    addText.innerHTML = '<i class="fas fa-times-circle"></i> Out of Stock';
                }

                // Hide any previous messages
                hideMessage();
            }

            function resetSelection() {
                selectedSize = null;
                selectedColor = null;
                currentVariant = null;
                
                document.querySelectorAll('.size-btn, .color-btn').forEach(btn => {
                    btn.classList.remove('active', 'disabled');
                    btn.disabled = false;
                });
                
                document.getElementById('selectedVariantInfo').style.display = 'none';
                document.getElementById('addToCartBtn').disabled = true;
                document.getElementById('addToCartText').innerHTML = '<i class="fas fa-shopping-cart"></i> Select Size & Color';
                
                // Reset stock status
                document.getElementById('stockStatus').className = 'stock-status';
                document.getElementById('stockStatus').innerHTML = '<i class="fas fa-info-circle"></i><span>Select a variant to check availability</span>';
            }

            function changeImage(element) {
                document.getElementById('mainImage').src = element.src;
                document.querySelectorAll('.thumbnail').forEach(t => t.classList.remove('active'));
                element.classList.add('active');
            }

            function showMessage(text, type) {
                const msgBox = document.getElementById('messageBox');
                msgBox.textContent = text;
                msgBox.className = 'message ' + type;
                msgBox.style.display = 'block';
                
                setTimeout(hideMessage, 3000);
            }

            function hideMessage() {
                document.getElementById('messageBox').style.display = 'none';
            }

            // Initialize on page load
            document.addEventListener('DOMContentLoaded', function() {
                resetSelection();
            });

            // Form submission validation
            document.getElementById('addToCartForm').addEventListener('submit', function(e) {
                if (!currentVariant || currentVariant.stock <= 0) {
                    e.preventDefault();
                    showMessage('Please select an available variant', 'error');
                }
            });
        </script>

        <%
            } else {
        %>
        <div style="text-align:center; padding:50px;">
            <h2>Product Not Found</h2>
            <a href="LoginPage.jsp" class="action-btn" style="background:#4CAF50; color:#000; text-decoration:none; display:inline-block; width:auto; padding:12px 30px;">Back to Products</a>
        </div>
        <% } %>
    </div>
</div>

</body>
</html>