<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="com.TreckTrack.bin.Trekker" %>
<!DOCTYPE html>
<html>
<head>
<title>ShopEase | Dashboard</title>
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
        gap: 30px;
        flex-wrap: wrap;
        justify-content: center;
        position: relative;
        z-index: 1;
        margin-top: 0;
        transition: all 0.4s;
        min-height: 100vh;
    }

    .card {
        background: #262632;
        width: 280px;
        height:450px;
        padding: 10px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        text-align: center;
    }
    
    .hello{
        display: flex;
        flex-direction: row;
        gap:40px;
        justify-content:center;
        align-items: center;
    }
    
    /* Category Card Styles */
    .category-card {
        background: #262632;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        transition: all 0.3s ease;
    }
    
    .category-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 15px 40px rgba(0,0,0,0.7);
    }
    
    .category-image {
        width: 100%;
        height: 200px;
        object-fit: cover;
        transition: transform 0.5s ease;
    }
    
    .category-card:hover .category-image {
        transform: scale(1.05);
    }
    
    .category-content {
        padding: 20px;
        text-align: center;
    }
    
    .category-title {
        color: #4CAF50;
        font-size: 1.4em;
        margin: 0 0 10px 0;
        font-weight: 600;
    }
    
    .category-description {
        color: #ccc;
        font-size: 0.9em;
        margin-bottom: 20px;
        line-height: 1.5;
        min-height: 40px;
    }
    
    .category-btn {
        width: 100%;
        padding: 12px;
        background: #4CAF50;
        color: #000;
        border: none;
        border-radius: 8px;
        font-weight: bold;
        cursor: pointer;
        transition: background 0.3s;
        font-size: 1em;
    }
    
    .category-btn:hover {
        background: #43a047;
    }
</style>
</head>
<body>
    <%@ include file="header.jsp" %>
    
    <!-- Dashboard Cards -->
    <div class="dashboard">
       
        <!-- Hero Section -->
        <div style="background: linear-gradient(135deg, #FFFFFF 0%, #F5F7FA 30%, #E3E6F0 100%); height:600px;width: 90vw; margin-left: 13px; padding-left:40px;padding-right:40px; margin-bottom: 30px;  display: flex; align-items: center; justify-content: center; position: relative; overflow: hidden; box-shadow: 0 5px 30px rgba(0,0,0,0.05);">
            <!-- Content Container -->
            <div style="width: 100%; max-width: 1400px; display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 40px; padding: 0 40px; z-index: 1;">
                <!-- Text Content -->
                <div style="flex: 1; min-width: 300px; z-index: 2;">
                    <h1 style="color: #2D3748; font-size: 3.5em; margin-bottom: 25px; line-height: 1.2; font-weight: 800; letter-spacing: -1px;">Welcome to ShopEase</h1>
                    <p style="color: #4A5568; font-size: 1.4em; margin-bottom: 35px; line-height: 1.6; font-weight: 500;">Explore premium products across all categories. Quality meets style in our curated collection.</p>
                    
                    <!-- Features List -->
                    <div style="display: flex; flex-direction: column; gap: 18px; margin-bottom: 35px;">
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div style="width: 36px; height: 36px; background: linear-gradient(45deg, #4299E1, #3182CE); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 1.1em;">1</div>
                            <span style="color: #2D3748; font-weight: 500; font-size: 1.1em;">Wide range of product categories</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div style="width: 36px; height: 36px; background: linear-gradient(45deg, #ED8936, #DD6B20); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 1.1em;">2</div>
                            <span style="color: #2D3748; font-weight: 500; font-size: 1.1em;">Premium quality guaranteed</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div style="width: 36px; height: 36px; background: linear-gradient(45deg, #48BB78, #38A169); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 1.1em;">3</div>
                            <span style="color: #2D3748; font-weight: 500; font-size: 1.1em;">Fast shipping & easy returns</span>
                        </div>
                    </div>
                    
                    <!-- Call to Action Button -->
                    <a href="#categories" style="display: inline-block; padding: 18px 35px; background: linear-gradient(45deg, #4299E1, #667EEA); color: #FFFFFF; text-decoration: none; border-radius: 10px; font-weight: bold; font-size: 1.2em; transition: all 0.3s; box-shadow: 0 8px 20px rgba(66, 153, 225, 0.3);">Explore Categories</a>
                </div>
                
                <!-- Image Content -->
                <div style="flex: 1; min-width: 300px; display: flex; justify-content: center; z-index: 2;">
                    <div style="position: relative; width: 100%; max-width: 650px;">
                        <img src="images/mainshoe.jpg" alt="Premium Products" style="width: 100%; height: auto; filter: drop-shadow(0 20px 30px rgba(0,0,0,0.15)); transform: rotate(-5deg);">
                        
                        <!-- Floating Badge -->
                        <div style="position: absolute; top: 30px; right: 30px; background: linear-gradient(45deg, #ED8936, #C05621); color: #FFFFFF; padding: 14px 26px; border-radius: 50px; font-weight: bold; box-shadow: 0 8px 20px rgba(237, 137, 54, 0.3); font-size: 1em; z-index: 3; border: 3px solid white;">
                             TOP RATED
                        </div>
                        
                        <!-- Price Tag -->
                        <div style="position: absolute; bottom: 40px; left: 30px; background: #FFFFFF; color: #2D3748; padding: 20px 30px; border-radius: 15px; box-shadow: 0 15px 30px rgba(0,0,0,0.1); border: 2px solid #E2E8F0; z-index: 3;">
                            <div style="font-size: 1em; color: #718096; font-weight: 500; margin-bottom: 5px;">Special Offer</div>
                            <div style="display: flex; align-items: baseline; gap: 12px;">
                                <span style="font-size: 2.2em; font-weight: bold; color: #4299E1;">$89.99</span>
                                <span style="color: #A0AEC0; text-decoration: line-through; font-size: 1.2em;">$129.99</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Background Effects -->
            <div style="position: absolute; top: -100px; right: -100px; width: 500px; height: 500px; background: radial-gradient(circle, rgba(66, 153, 225, 0.08) 0%, rgba(66, 153, 225, 0) 70%); border-radius: 50%;"></div>
            <div style="position: absolute; bottom: -150px; left: -150px; width: 600px; height: 600px; background: radial-gradient(circle, rgba(237, 137, 54, 0.05) 0%, rgba(237, 137, 54, 0) 70%); border-radius: 50%;"></div>
        </div>
        
        <!-- Search and Filter Section -->
        <div style="background: #2d2d39; border-radius: 10px; padding: 15px 25px; margin: 0 0 40px 0; box-shadow: 0 5px 20px rgba(0,0,0,0.3); display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 15px;">
            <!-- Search Bar -->
            <div style="display: flex; align-items: center; gap: 8px; min-width: 300px;">
                <input type="text" placeholder="Search by Keyword" style="flex: 1; padding: 10px 15px; border: 1px solid #444; border-radius: 20px 0 0 20px; outline: none; font-size: 14px; background: #1c1c24; color: #fff;">
                <button style="padding: 10px 20px; background: #4CAF50; color: #000; border: none; border-radius: 0 20px 20px 0; font-weight: bold; cursor: pointer; font-size: 14px; transition: all 0.3s;">
                    <span style="margin-right: 5px;">🔍</span> Search
                </button>
            </div>
            
            <!-- Sort Options -->
            <div style="display: flex; gap: 10px;">
                <select style="padding: 10px 15px; border-radius: 8px; border: 1px solid #444; background: #1c1c24; color: #fff;">
                    <option>Sort by: Featured</option>
                    <option>Price: Low to High</option>
                    <option>Price: High to Low</option>
                    <option>Newest First</option>
                </select>
            </div>
        </div>
        
        <!-- Categories Grid -->
        <div id="categories" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 30px; width: 100%; max-width: 1400px; margin: auto;">
            
            <!-- ELECTRONICS -->
            <form action="ShowProduct" method="get" class="category-card">
                <input type="hidden" name="category" value="Electronics">
                <img src="images/iphone15-pro.jpg" alt="Electronics" class="category-image">
                <div class="category-content">
                    <h3 class="category-title">Electronics</h3>
                    <p class="category-description">Smartphones · Laptops · TVs · Headphones</p>
                    <button type="submit" class="category-btn">
                        Explore Electronics
                    </button>
                </div>
            </form>

            <!-- CLOTHING -->
            <form action="ShowProduct" method="get" class="category-card">
                <input type="hidden" name="category" value="Clothing">
                <img src="images/nike-airmax.jpg" alt="Clothing" class="category-image">
                <div class="category-content">
                    <h3 class="category-title">Clothing</h3>
                    <p class="category-description">Shoes · Jeans · Jackets · Shirts</p>
                    <button type="submit" class="category-btn">
                        Explore Clothing
                    </button>
                </div>
            </form>

            <!-- GROCERY -->
            <form action="ShowProduct" method="get" class="category-card">
                <input type="hidden" name="category" value="Grocery">
                <img src="images/rice1.jpg" alt="Grocery" class="category-image">
                <div class="category-content">
                    <h3 class="category-title">Grocery</h3>
                    <p class="category-description">Food · Oil · Tea · Coffee · Essentials</p>
                    <button type="submit" class="category-btn">
                        Explore Grocery
                    </button>
                </div>
            </form>

            <!-- BOOKS -->
            <form action="ShowProduct" method="get" class="category-card">
                <input type="hidden" name="category" value="Books">
                <img src="images/harrypotter.jpg" alt="Books" class="category-image">
                <div class="category-content">
                    <h3 class="category-title">Books</h3>
                    <p class="category-description">Fiction · Self-help · Technology · Novels</p>
                    <button type="submit" class="category-btn">
                        Explore Books
                    </button>
                </div>
            </form>

            <!-- BEAUTY -->
            <form action="ShowProduct" method="get" class="category-card">
                <input type="hidden" name="category" value="Beauty">
                <img src="images/lakme1.jpg" alt="Beauty" class="category-image">
                <div class="category-content">
                    <h3 class="category-title">Beauty</h3>
                    <p class="category-description">Makeup · Skincare · Haircare · Cosmetics</p>
                    <button type="submit" class="category-btn">
                        Explore Beauty
                    </button>
                </div>
            </form>

            <!-- HEALTH -->
            <form action="ShowProduct" method="get" class="category-card">
                <input type="hidden" name="category" value="Health">
                <img src="images/thermo1.jpg" alt="Health" class="category-image">
                <div class="category-content">
                    <h3 class="category-title">Health</h3>
                    <p class="category-description">Medical · Supplements · Fitness · Wellness</p>
                    <button type="submit" class="category-btn">
                        Explore Health
                    </button>
                </div>
            </form>

            <!-- HOME & KITCHEN -->
            <form action="ShowProduct" method="get" class="category-card">
                <input type="hidden" name="category" value="Home & Kitchen">
                <img src="images/kitchenaid-mixer.jpg" alt="Home & Kitchen" class="category-image">
                <div class="category-content">
                    <h3 class="category-title">Home & Kitchen</h3>
                    <p class="category-description">Appliances · Cookware · Furniture · Decor</p>
                    <button type="submit" class="category-btn">
                        Explore Home
                    </button>
                </div>
            </form>

           	

           

            <!-- TOYS & GAMES -->
            <form action="ShowProduct" method="get" class="category-card">
                <input type="hidden" name="category" value="Toys">
                <img src="images/wilson-basketball.jpg" alt="Toys & Games" class="category-image">
                <div class="category-content">
                    <h3 class="category-title">Toys & Games</h3>
                    <p class="category-description">Board games · Sports · Puzzles · Collectibles</p>
                    <button type="submit" class="category-btn">
                        Explore Toys
                    </button>
                </div>
            </form>

          </div>  
        
        <!-- Shopping Info Section -->
        <div style="display: flex; justify-content: space-around; background: #262632; border-radius: 15px; padding: 30px; margin-top: 50px; flex-wrap: wrap; gap: 20px;">
            <div style="text-align: center; flex: 1; min-width: 200px;">
                <div style="font-size: 2.5em; color: #4CAF50; margin-bottom: 10px;">🚚</div>
                <h4 style="color: #fff; margin: 0 0 10px 0;">Free Shipping</h4>
                <p style="color: #ccc; margin: 0;">On orders over $100</p>
            </div>
            <div style="text-align: center; flex: 1; min-width: 200px;">
                <div style="font-size: 2.5em; color: #4CAF50; margin-bottom: 10px;">↩️</div>
                <h4 style="color: #fff; margin: 0 0 10px 0;">30-Day Returns</h4>
                <p style="color: #ccc; margin: 0;">Easy return policy</p>
            </div>
            <div style="text-align: center; flex: 1; min-width: 200px;">
                <div style="font-size: 2.5em; color: #4CAF50; margin-bottom: 10px;">🛡️</div>
                <h4 style="color: #fff; margin: 0 0 10px 0;">2-Year Warranty</h4>
                <p style="color: #ccc; margin: 0;">Manufacturer warranty</p>
            </div>
            <div style="text-align: center; flex: 1; min-width: 200px;">
                <div style="font-size: 2.5em; color: #4CAF50; margin-bottom: 10px;">⭐</div>
                <h4 style="color: #fff; margin: 0 0 10px 0;">Premium Quality</h4>
                <p style="color: #ccc; margin: 0;">Curated collection</p>
            </div>
        </div>
    </div>
</body>
</html>