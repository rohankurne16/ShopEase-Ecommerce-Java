package com.TreckTrack.adminDAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.TreckTrack.bin.Product;

public class UpdateProductDAO {
	Product p = new Product();
	
	public Product update(int pid) throws ClassNotFoundException, SQLException {
	    Class.forName("com.mysql.jdbc.Driver");
	    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
	    
	    PreparedStatement ps = con.prepareStatement("select * from products where id = ?");
	    ps.setInt(1, pid);
	    ResultSet rs = ps.executeQuery();

	    if(rs.next()) {
	        Product p = new Product(); // local variable
	        p.setId(rs.getInt("id"));  // don't forget to set the ID
	        p.setName(rs.getString("name"));
	        p.setCategory(rs.getString("category"));

	       
	        p.setDescription(rs.getString("description"));
	        p.setImage(rs.getString("image"));
	        return p;
	    }

	    return null; // return null if product not found
	}

	
	public boolean edit(Product pp) throws ClassNotFoundException, SQLException {
	
	Class.forName("com.mysql.jdbc.Driver");
	
	Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
	
	PreparedStatement ps = con.prepareStatement("update products set name = ?, category = ?, price = ?,  description = ?, image = ? where id = ?");
	
	
	
	ps.setString(1, pp.getName());
	ps.setString(2, pp.getCategory());
	ps.setDouble(3, pp.getPrice());
	
	ps.setString(4, pp.getDescription());
	ps.setString(5, pp.getImage());
	ps.setInt(6, pp.getId());
			
	int re = ps.executeUpdate();
	
	if(re>0) {
		return true;
	}
	return false;
	
	
	
	
}

	

}
