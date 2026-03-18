
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ page import="com.TreckTrack.bin.Trekker" %>



<!DOCTYPE html>
<html>
<head>
<title>Update Profile</title>

<style>
body{
    background:#1c1c24;
    font-family: Arial, sans-serif;
    color:#fff;
}

.form-box{
    width:400px;
    margin:60px auto;
    background:#2d2d39;
    padding:25px;
    border-radius:10px;
}

h2{
    text-align:center;
    color:#4CAF50;
}

input{
    width:100%;
    padding:10px;
    margin:8px 0;
    border-radius:6px;
    border:none;
}

button{
    width:100%;
    padding:10px;
    margin-top:15px;
    background:#4CAF50;
    border:none;
    border-radius:6px;
    font-weight:bold;
    cursor:pointer;
}
</style>
</head>

<body>

<div class="form-box">
    <h2>Update Profile</h2>
    
   <%
		Trekker t = (Trekker) session.getAttribute("loggeduser");
		if(t == null){
    		response.sendRedirect("Login.jsp");
    		return;
		}
	%>

   
     
    <form action="UpdateServlet" method="post">

        
        <input type="text" name="name" value="<%= t.getName() %>" placeholder="Name">

        <input type="text" name="city" value="<%= t.getCity() %>" placeholder="City">

        <input type="text" name="address" value="<%= t.getAddress() %>" placeholder="Address">

        <input type="text" name="contact"  value="<%= t.getContact() %>" placeholder="Contact">

        <input type="email" name="email" value="<%= t.getEmail()  %>" placeholder="Email">

        <input type="password" name="pass" value="<%= t.getPass()  %>" placeholder="Password">
        
        

        <input type="file" name="img" value="<%= t.getImg() %>" placeholder="Drag new Image">
        
       <input type="hidden" name="id" value="<%= t.getId() %>">
       
      

        <button type="submit">Update</button>
        
        

    </form>
    
    
</div>

</body>
</html>
