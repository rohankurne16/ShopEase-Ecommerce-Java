package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class CancleOrderDAO {
	
	public boolean cancle(int user_id, int order_id) throws ClassNotFoundException, SQLException {
		
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = con.prepareStatement("update orders set status = 'Cancelled' where order_id = ? and user_id = ? ");
		
		ps.setInt(2, user_id);
		
		ps.setInt(1, order_id);
		
		int re = ps.executeUpdate();
		
		if(re>0) {
			return true;
		}
		else {
			return false;
		}
		
		
		
		
	}

}
