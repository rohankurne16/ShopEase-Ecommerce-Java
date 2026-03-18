package com.TreckTrack.adminDAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import com.TreckTrack.bin.Product;

public class ShowAllProductsDAO {
	
	public ArrayList<Product> showallproducts() throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		Statement stmt = con.createStatement();
		
		ResultSet rs = stmt.executeQuery("select * from products");
		
		ArrayList<Product> productlist = new ArrayList<Product>();
		
		while(rs.next()) {
			
			Product p = new Product();
			
			p.setId(rs.getInt("id"));
			p.setName(rs.getString("name"));
			p.setCategory(rs.getString("category"));


			p.setDescription(rs.getString("description"));
			p.setImage(rs.getString("image"));
			
			productlist.add(p);
			
			
			
		}
		return productlist;
		
	}
	
	

}
