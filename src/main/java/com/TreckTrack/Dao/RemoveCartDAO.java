package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class RemoveCartDAO {

	public boolean clear(int user_id,int vid) throws ClassNotFoundException, SQLException {
		
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = con.prepareStatement("delete from cart where user_id = ? and variant_id = ?");
		
		ps.setInt(1, user_id);
		ps.setInt(2, vid);  

		
		int y = ps.executeUpdate();
		if(y>0) {
			return true;
		}
		return false;
	}
	
public boolean clearall(int user_id) throws ClassNotFoundException, SQLException {
		
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = con.prepareStatement("delete from cart where user_id = ? ");
		
		ps.setInt(1, user_id);
		

		
		int y = ps.executeUpdate();
		if(y>0) {
			return true;
		}
		return false;
	}
	
	
}
