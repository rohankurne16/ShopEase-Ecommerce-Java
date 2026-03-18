package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;

import com.TreckTrack.bin.Product;

public class WishlistDAO {
	
	
	public boolean checkpresence(int uid, int productId) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");

        PreparedStatement ps = con.prepareStatement("select * from wishlist where user_id = ? and product_id = ? ");
        
        ps.setInt(1, uid);
        
        ps.setInt(2, productId);
        
        ResultSet rs = ps.executeQuery();
        
        while(rs.next()) {
        	return true;
        }
        return false;
		
	}
	
	
	
	
	 public boolean insert(int uid, int productId)
	            throws ClassNotFoundException, SQLException {

	        Class.forName("com.mysql.cj.jdbc.Driver");

	        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");

	        String sql = "INSERT INTO wishlist(user_id, product_id) VALUES (?, ?)";
	        PreparedStatement ps = con.prepareStatement(sql);

	        ps.setInt(1, uid);
	        ps.setInt(2, productId);

	       int re = ps.executeUpdate();
	       
	       if(re>0) {
	    	   return true ;
	       }
	       return false;
	    }
	
	
	public ArrayList<Product> show (int userId) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		String sql =
		        "SELECT p.* " +
		        "FROM wishlist w " +
		        "JOIN products p ON w.product_id = p.id " +
		        "WHERE w.user_id = ?";

		    PreparedStatement ps = con.prepareStatement(sql);
		
		 ps.setInt(1, userId);
		
		ResultSet rs = ps.executeQuery();
		
		ArrayList<Product> list = new ArrayList<Product>();
		
		while(rs.next()) {
			
			  Product p = new Product();
		        p.setId(rs.getInt("id"));
		        p.setName(rs.getString("name"));
		        p.setDescription(rs.getString("description"));

		        p.setImage(rs.getString("image"));
		     

		        list.add(p);
			
		}
		
		return list;
	}

}
