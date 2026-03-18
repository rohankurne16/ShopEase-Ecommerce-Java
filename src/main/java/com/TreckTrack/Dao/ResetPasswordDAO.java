package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.TreckTrack.bin.Trekker;

public class ResetPasswordDAO {
	
	public boolean  newpass(String email,String pass) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = con.prepareStatement("update trekker set pass = ? where email = ?");
		
		Trekker t = new Trekker();
		
		ps.setString(1, pass);
		ps.setString(2, email);
		
		int re = ps.executeUpdate();
	
		if(re>0) {
			return true;
		}
		return false;
		
		
		
		
		
	}

	

}
