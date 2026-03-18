package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class ForgotPasswordDAO {
	
	public String check(String email) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = con.prepareStatement("select * from trekker where email=?");
		
		ps.setString(1, email);
		
		ResultSet rs = ps.executeQuery();
		
		while(rs.next()) {
			
			return rs.getString("name");
			
		}
		return null;
		
		
		
	}

}
