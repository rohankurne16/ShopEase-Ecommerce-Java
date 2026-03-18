package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.TreckTrack.bin.Product;
import com.TreckTrack.bin.Product_Variant;

public class AddToCartDAO {

	

	public boolean check(int variantId, int userId) throws ClassNotFoundException, SQLException {
	    Class.forName("com.mysql.cj.jdbc.Driver");
	    Connection con = DriverManager.getConnection(
	        "jdbc:mysql://localhost:3306/JDBC1", "root", "root"
	    );

	    PreparedStatement ps = con.prepareStatement(
	        "SELECT 1 FROM cart WHERE user_id=? AND variant_id=?"
	    );
	    ps.setInt(1, userId);
	    ps.setInt(2, variantId);

	    ResultSet rs = ps.executeQuery();
	    boolean exists = rs.next();

	    rs.close();
	    ps.close();
	    con.close();

	    return exists;
	}

	
	public void addToCart(int variantId, int userId, String size, String color) throws ClassNotFoundException, SQLException {
	    Class.forName("com.mysql.cj.jdbc.Driver");
	    Connection con = DriverManager.getConnection(
	        "jdbc:mysql://localhost:3306/JDBC1", "root", "root"
	    );

	    if (check(variantId, userId)) {
	        // Update quantity only
	        PreparedStatement ps = con.prepareStatement(
	            "UPDATE cart SET quantity = quantity + 1, size=?, color=? WHERE user_id=? AND variant_id=?"
	        );
	        ps.setString(1, size);
	        ps.setString(2, color);
	        ps.setInt(3, userId);
	        ps.setInt(4, variantId);
	        ps.executeUpdate();
	        ps.close();
	    } else {
	        // Insert new row with size and color
	        PreparedStatement ps = con.prepareStatement(
	            "INSERT INTO cart(user_id, variant_id, quantity, size, color) VALUES (?, ?, 1, ?, ?)"
	        );
	        ps.setInt(1, userId);
	        ps.setInt(2, variantId);
	        ps.setString(3, size);
	        ps.setString(4, color);
	        ps.executeUpdate();
	        ps.close();
	    }

	    con.close();
	}


	public ArrayList<Product> add(int user_id) throws ClassNotFoundException, SQLException {
	    Class.forName("com.mysql.cj.jdbc.Driver");

	    Connection co = DriverManager.getConnection(
	        "jdbc:mysql://localhost:3306/JDBC1?useSSL=false", "root", "root"
	    );

	    String sql =
	        "SELECT p.*, c.quantity, pv.variant_id, pv.color, pv.size, pv.stock ,pv.price " +
	        "FROM cart c " +
	        "JOIN product_variant pv ON c.variant_id = pv.variant_id " +
	        "JOIN products p ON pv.product_id = p.id " +
	        "WHERE c.user_id = ?";

	    PreparedStatement ps = co.prepareStatement(sql);
	    ps.setInt(1, user_id);

	    ResultSet rs = ps.executeQuery();
	    ArrayList<Product> plist = new ArrayList<>();

	    while (rs.next()) {
	    	
	    	Product item = new Product();
	    	item.setId(rs.getInt("id"));
	    	item.setName(rs.getString("name"));
	    	item.setQuantity(rs.getInt("quantity"));
	    	item.setImage(rs.getString("image"));

	    	Product_Variant variant = new Product_Variant();
	    	variant.setVariantId(rs.getInt("variant_id"));
	    	variant.setColor(rs.getString("color"));
	    	variant.setSize(rs.getString("size"));
	    	variant.setStock(rs.getInt("stock"));
	    	variant.setPrice(rs.getDouble("price"));

	    	item.setSelectedVariant(variant);
	    	item.setPrice(rs.getDouble("price")); // 🔥 REQUIRED

	    	plist.add(item);

	    }

	    rs.close();
	    ps.close();
	    co.close();

	    return plist;
	}


	public int count (int user_id) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection co =DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = co.prepareStatement("SELECT COALESCE(SUM(quantity),0) FROM cart WHERE user_id=?");
		
		ps.setInt(1, user_id);
		
		 ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            return rs.getInt(1);
	        }
	        return 0;
		
	}
	
	
}
