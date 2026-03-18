package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import com.TreckTrack.bin.Product;
import com.mysql.cj.jdbc.Blob;



public class ShowETCDAO {


	public ArrayList<Product> showprod(String category) throws ClassNotFoundException, SQLException   {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con =  DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement stmt = con.prepareStatement("select * from products where category = ?");
		
		stmt.setString(1, category);
		
		ResultSet rs = stmt.executeQuery();
		
	
		
		ArrayList<Product> arr = new ArrayList<Product>();
		
		while(rs.next()) {
			
			Product p = new Product();
			
			 p.setId(rs.getInt("id"));
             p.setName(rs.getString("name"));
             p.setCategory(rs.getString("category"));

           
             p.setDescription(rs.getString("description"));
             p.setImage(rs.getString("image"));
			
            
			arr.add(p);
		}
		
		return arr;
		
	}
}
