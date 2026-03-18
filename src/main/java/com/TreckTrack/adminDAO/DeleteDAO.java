package com.TreckTrack.adminDAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class DeleteDAO {

	public boolean delete(int id) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = con.prepareStatement("delete from trekker where id = ?");
		
		ps.setInt(1, id);
		
		int re = ps.executeUpdate();
		
		if(re>0) {
			return true;
		}
		else {
			return false;
		}
		
		
	}
	
}
