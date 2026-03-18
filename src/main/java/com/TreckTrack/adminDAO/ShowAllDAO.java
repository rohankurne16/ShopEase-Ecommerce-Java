package com.TreckTrack.adminDAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import com.TreckTrack.bin.Trekker;

public class ShowAllDAO {
	
	
	public ArrayList<Trekker> showall() throws ClassNotFoundException, SQLException {
		

		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		Statement stmt = con.createStatement();
		
		ResultSet rs = stmt.executeQuery("Select * from trekker");
		
		ArrayList<Trekker> arr = new ArrayList<Trekker>();
		
		while(rs.next()) {
			
			Trekker t = new Trekker();
			
			t.setId(rs.getInt("id"));
			t.setName(rs.getString("name"));
			t.setCity(rs.getString("city"));
			t.setAddress(rs.getString("address"));
			t.setAdhar(rs.getString("adhar"));
			t.setContact(rs.getString("contact"));
			t.setEmail(rs.getString("email"));
			t.setCountry(rs.getString("country"));
			t.setState(rs.getString("state"));
			
			t.setPincode(rs.getString("pincode"));
		
			t.setRegistration_date(rs.getDate("registration_date"));
			t.setRegistration_time(rs.getTime("registration_time"));
			t.setImg(rs.getString("img"));
			
			arr.add(t);
			
			
			
		}
		return arr;
	}

	public Trekker getUserById(int user_id) throws SQLException, ClassNotFoundException {
		 	Class.forName("com.mysql.jdbc.Driver");
		    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		    
		    PreparedStatement ps = con.prepareStatement("select * FROM trekker WHERE id = ?");
		    ps.setInt(1, user_id);
		    
		    ResultSet rs = ps.executeQuery();
		    Trekker t = null;
		    
		    if(rs.next()) {
		        t = new Trekker();
		        t.setId(rs.getInt("id"));
		        t.setName(rs.getString("name"));
		        t.setCity(rs.getString("city"));
		        t.setState(rs.getString("state"));
		        t.setCountry(rs.getString("country"));
		        t.setPincode(rs.getString("pincode"));
		        t.setContact(rs.getString("contact"));
		        t.setEmail(rs.getString("email"));
		        t.setAddress(rs.getString("address"));
		        t.setAdhar(rs.getString("adhar"));
		        t.setImg(rs.getString("img"));
		        t.setRegistration_date(rs.getDate("registration_date"));
		        t.setRegistration_time(rs.getTime("registration_time"));
		    }
		    
		    rs.close();
		    ps.close();
		    con.close();
		    
		    return t;
	}
	
		
		
}


