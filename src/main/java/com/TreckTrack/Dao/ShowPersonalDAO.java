package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.TreckTrack.bin.Trekker;

public class ShowPersonalDAO {

	public ArrayList<Trekker> showp(int id) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement ps = con.prepareStatement("Select * from trekker where id=?");
		
		ps.setInt(1, id);
		
		ResultSet rs = ps.executeQuery();
		
		ArrayList<Trekker> arr = new ArrayList<Trekker>();
		
		if(rs.next()){
			
			
			Trekker t = new Trekker();
		
			t.setName(rs.getString("name"));
			t.setCity(rs.getString("city"));
			t.setAddress(rs.getString("address"));
			t.setAdhar(rs.getString("adhar"));
			t.setContact(rs.getString("contact"));
			t.setEmail(rs.getString("email"));
			t.setImg(rs.getString("img"));
			
			arr.add(t);
			
		}
		else {
			
		}
		return arr;
		
		
	}
}
