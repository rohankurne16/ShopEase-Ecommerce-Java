package com.TreckTrack.adminDAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import com.TreckTrack.bin.Trekker;

public class ShowLogsDAO {

	public ArrayList<Trekker> logs() throws ClassNotFoundException, SQLException {
		
		

		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		Statement st = con.createStatement();
		
		ResultSet rs = st.executeQuery("select * from login");
		
		ArrayList<Trekker> arr = new ArrayList<Trekker>();
		
		while(rs.next()) {
			
			
			Trekker t = new Trekker();
			
			t.setName(rs.getString("name"));
			t.setEmail(rs.getString("email"));
			t.setLoginDate(rs.getDate("login_date"));
			t.setLoginTime(rs.getTime("login_time"));
			t.setLogoutDate(rs.getDate("logout_date"));
			t.setLogoutTime(rs.getTime("logout_time"));
			
			arr.add(t);
		}
		
		return arr;
		
		
	}
	
}
