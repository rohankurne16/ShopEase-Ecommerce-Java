package com.TreckTrack.adminDAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.TreckTrack.bin.Product;

public class AddProductDAO {
	
	public boolean addprod(Product p1) throws ClassNotFoundException, SQLException {
		

		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = con.prepareStatement("insert into products (name, category, description, image)VALUES (?, ?, ?, ?)");
		ps.setString(1, p1.getName());
		ps.setString(2,p1.getCategory());
		
		
		ps.setString(3, p1.getDescription());
		ps.setString(4, p1.getImage());
		
		
		int re = ps.executeUpdate();
		
		if(re>0) {
			return true;
		}
		else {
			return false;
		}
	}
	

	public int getproductcount() throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = con.prepareStatement("select count(*) from products");
		
		ResultSet re = ps.executeQuery();
		
		
	int 	prodcount = 0 ;
	
		while(re.next()) {
			
			prodcount =  re.getInt(1);
			
		}
		return prodcount;
		
		
	}
	
	}
