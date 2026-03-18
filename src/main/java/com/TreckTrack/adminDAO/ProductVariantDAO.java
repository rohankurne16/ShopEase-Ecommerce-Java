package com.TreckTrack.adminDAO;
import java.sql.*;
import java.util.List;


public class ProductVariantDAO {

	
	    public int insertVariant(int productId, String size, String color, double price, int stock) throws SQLException, ClassNotFoundException {

	       int variantId = 0;
	       
	       Class.forName("com.mysql.jdbc.Driver");
	   	
	   		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
	   	

	        String sql = "insert into product_variant(product_id, size, color, price, stock, status) values (?, ?, ?, ?, ?, 1)";

	        PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

	        ps.setInt(1, productId);
	        ps.setString(2, size);
	        ps.setString(3, color);
	        ps.setDouble(4, price);
	        ps.setInt(5, stock);

	        ps.executeUpdate();

	        ResultSet rs = ps.getGeneratedKeys();
	        if (rs.next()) {
	            variantId = rs.getInt(1);
	        }

	        return variantId;
	    }

	   
	    public void insertVariantImages(int variantId, List<String> imageUrls) throws SQLException, ClassNotFoundException {

	        
	    	Class.forName("com.mysql.jdbc.Driver");
	    	
	    	Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
	    	
	        PreparedStatement ps = con.prepareStatement("insert into product_variant_images (variant_id, image_url) values (?, ?)");

	        for (String url : imageUrls) {
	            ps.setInt(1, variantId);
	            ps.setString(2, url);
	            ps.addBatch();
	        }

	        ps.executeBatch();
	    }

	   
	    public boolean variantExists(int productId, String size, String color) throws SQLException, ClassNotFoundException {

	    	Class.forName("com.mysql.jdbc.Driver");
	    	
	    	Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
	    	

	        PreparedStatement ps = con.prepareStatement("select variant_id from product_variant where product_id=? and size=? and color=?");
	        ps.setInt(1, productId);
	        ps.setString(2, size);
	        ps.setString(3, color);

	        ResultSet rs = ps.executeQuery();
	        return rs.next();
	    }
	

}
