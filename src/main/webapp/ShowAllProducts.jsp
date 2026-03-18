<%@ page import="java.util.Map" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.TreckTrack.bin.Product" %>

<%
Map<String, ArrayList<Product>> categoryMap =
(Map<String, ArrayList<Product>>) session.getAttribute("productsByCategory");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - Products</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>

body{
margin:0;
background:#14141b;
font-family:Segoe UI;
}

/* Dashboard */
.products-dashboard{
padding:30px 50px;
min-height:100vh;
}

/* Admin Header */
.admin-header{
background:linear-gradient(135deg,#23232d,#1a1a22);
padding:25px 35px;
border-radius:14px;
border:1px solid #2e2e38;
margin-bottom:35px;
box-shadow:0 8px 25px rgba(0,0,0,0.4);
}

.header-content{
display:flex;
align-items:center;
justify-content:space-between;
}

.header-left{
display:flex;
align-items:center;
gap:18px;
}

.admin-icon{
font-size:32px;
color:#4CAF50;
}

.header-text h1{
color:#fff;
margin:0;
font-size:26px;
}

.header-text p{
color:#9e9e9e;
margin:4px 0 0;
}

/* Page Header */
.page-header{
text-align:center;
margin-bottom:40px;
}

.page-title{
color:#4CAF50;
font-size:32px;
font-weight:600;
}

/* Category Header */
.category-header{
background:#1f1f29;
padding:18px 25px;
border-radius:12px;
margin:35px 0 20px;
border-left:5px solid #4CAF50;
display:flex;
justify-content:space-between;
align-items:center;
}

.category-title{
color:#fff;
font-size:20px;
display:flex;
gap:10px;
align-items:center;
}

.products-count{
background:#2a2a35;
padding:5px 14px;
border-radius:20px;
color:#bbb;
}

/* Grid */
.products-grid{
display:grid;
grid-template-columns:repeat(auto-fill,minmax(280px,1fr));
gap:25px;
}

/* Card */
.product-card{
background:#1e1e26;
border-radius:12px;
padding:18px;
border:1px solid #2f2f39;
transition:0.3s;
}

.product-card:hover{
transform:translateY(-6px);
border-color:#4CAF50;
box-shadow:0 10px 20px rgba(0,0,0,0.4);
}

.product-image{
width:100%;
height:190px;
object-fit:cover;
border-radius:8px;
margin-bottom:15px;
}

.product-name{
color:#fff;
font-size:18px;
font-weight:600;
}

.product-description{
color:#a9a9a9;
font-size:14px;
margin:10px 0 15px;
}

/* Buttons */
.action-buttons{
display:flex;
justify-content:space-between;
gap:10px;
flex-wrap:wrap;
}

.edit-btn{
padding:8px 16px;
border-radius:8px;
font-size:14px;
font-weight:600;
text-decoration:none;
border:none;
cursor:pointer;
display:flex;
align-items:center;
gap:6px;
transition:0.25s;
}

.edit-btn:hover{
transform:translateY(-2px);
}

.btn-edit{
background:#4CAF50;
color:black;
}

.btn-delete{
background:#e53935;
color:white;
}

.btn-variant{
background:#2196f3;
color:white;
}

/* Divider */
.category-divider{
margin:40px 0;
border:none;
height:1px;
background:#2c2c35;
}

/* Empty */
.empty-state{
text-align:center;
padding:60px;
background:#1e1e26;
border-radius:12px;
border:1px solid #2e2e38;
}

.empty-state h2{
color:#fff;
}

/* Back Button */
.back-section{
text-align:center;
margin-top:40px;
}

.back-btn{
padding:12px 28px;
background:#4CAF50;
color:black;
font-weight:bold;
border-radius:8px;
text-decoration:none;
transition:0.3s;
}

.back-btn:hover{
background:#43a047;
}

/* Responsive */
@media(max-width:768px){
.products-dashboard{
padding:20px;
}

.products-grid{
grid-template-columns:1fr;
}

.action-buttons{
flex-direction:column;
}
}

</style>
</head>

<body>

<div class="products-dashboard">

<!-- Admin Header -->
<div class="admin-header">
<div class="header-content">
<div class="header-left">
<div class="admin-icon">
<i class="fas fa-boxes"></i>
</div>
<div class="header-text">
<h1>Admin Dashboard</h1>
<p>View all products by category</p>
</div>
</div>
</div>
</div>

<!-- Page Header -->
<div class="page-header">
<div class="page-title">
<i class="fas fa-tags"></i> Products by Category
</div>
</div>

<%
if(categoryMap!=null && !categoryMap.isEmpty()){
for(String category:categoryMap.keySet()){

ArrayList<Product> products=categoryMap.get(category);
%>

<div class="category-header">
<div class="category-title">
<i class="fas fa-tag"></i> <%=category%>
</div>

<div class="products-count">
<%=products.size()%> product<%=products.size()>1?"s":""%>
</div>
</div>

<div class="products-grid">

<%
for(Product p:products){

if(p==null) continue;

String imageName=p.getImage();

if(imageName!=null && imageName.contains("\\")){
imageName=imageName.substring(imageName.lastIndexOf("\\")+1);
}
%>

<div class="product-card">

<img src="<%=request.getContextPath()%>/images/<%=imageName%>"
class="product-image"
onerror="this.src='<%=request.getContextPath()%>/images/placeholder.jpg';">

<div class="product-name">
<%=p.getName()%>
</div>

<div class="product-description">
<%=p.getDescription()%>
</div>

<div class="action-buttons">

<form action="DeleteProductServlet" method="post"
onsubmit="return confirm('Delete this product?');">

<input type="hidden" name="pid" value="<%=p.getId()%>">

<button type="submit" class="edit-btn btn-delete">
<i class="fa-solid fa-trash"></i> Delete
</button>

</form>

<a href="UpdateProductServlet?product_id=<%=p.getId()%>"
class="edit-btn btn-edit">
<i class="fas fa-edit"></i> Edit
</a>

<a href="AddDetails.jsp?productId=<%=p.getId()%>"
class="edit-btn btn-variant">
<i class="fas fa-layer-group"></i> Variants
</a>

</div>

</div>

<% } %>

</div>

<hr class="category-divider">

<% } }
else{ %>

<div class="empty-state">
<i class="fas fa-box-open"></i>
<h2>No Products Available</h2>
<p>There are no products in the system.</p>
</div>

<% } %>

<div class="back-section">
<a href="GetUserCount" class="back-btn">
<i class="fas fa-tachometer-alt"></i> Admin Dashboard
</a>
</div>

</div>

</body>
</html>