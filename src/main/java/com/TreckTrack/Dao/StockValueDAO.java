package com.TreckTrack.Dao;

import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;




public class StockValueDAO {
	
	public void cancelOrderStock(int orderId) throws Exception {

	    Class.forName("com.mysql.jdbc.Driver");
	    java.sql.Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");
	    
	    
	    PreparedStatement ps = con.prepareStatement("select variant_id, quantity FROM order_items WHERE order_id = ?");
	    
	    ps.setInt(1, orderId);

	    ResultSet rs = ps.executeQuery();

	    while (rs.next()) {
	    	
	        int vid = rs.getInt("variant_id");
	        
	        int qty = rs.getInt("quantity");

	       
	        PreparedStatement ps2 = con.prepareStatement("update product_variant set stock = stock + ? where variant_id = ?");
	        
	        ps2.setInt(1, qty);
	        
	        ps2.setInt(2, vid);
	        
	        ps2.executeUpdate();
	    }

	    
	}

	
	public void placeOrderStock(int vid) throws Exception {

	    Class.forName("com.mysql.jdbc.Driver");
	    java.sql.Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");
	    
	    
	    PreparedStatement ps = con.prepareStatement("select product_id, quantity FROM order_items WHERE order_id = ?");
	    
	    ps.setInt(1, vid);

	    ResultSet rs = ps.executeQuery();

	    while (rs.next()) {
	    	
	        int productId = rs.getInt("product_id");
	        
	        int qty = rs.getInt("quantity");

	       
	        PreparedStatement ps2 = con.prepareStatement("update product_variant set stock = stock - ? where variant_id = ?");
	        
	        ps2.setInt(1, qty);
	        
	        ps2.setInt(2, vid);
	        
	        ps2.executeUpdate();
	    }

	   
	}
	
	

}
