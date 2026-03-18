package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class ClearWishlistDAO {
	
	public boolean clear(int userId) throws ClassNotFoundException, SQLException {
		

		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = con.prepareStatement("delete from wishlist where user_id = ?");
		
		ps.setInt(1, userId);
		
		int re = ps.executeUpdate();
		
		if(re>0) {
			return true;
		}
		return false;
		
	}
	
	public boolean delete(int product_id, int user_id) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement p = con.prepareStatement("delete from wishlist where product_id = ? and user_id = ?");
		
		p.setInt(1, product_id);
		p.setInt(2, user_id);
		
		int r = p.executeUpdate();
		
		if(r>0) {
			return true;
		}
		else {
			return false;
		}
	}

}


