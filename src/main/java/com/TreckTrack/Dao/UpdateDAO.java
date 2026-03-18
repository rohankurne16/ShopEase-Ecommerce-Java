package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import com.TreckTrack.bin.Trekker;

public class UpdateDAO {
	
	public ArrayList<Trekker> update(int id) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		Statement stmt = con.createStatement();
		
		ResultSet rs = stmt.executeQuery("select * from trekker where id= "+id);
		
		ArrayList<Trekker> ar = new ArrayList<Trekker>();
		
		while(rs.next()) {
			
			Trekker t = new Trekker();
			
			t.setId(rs.getInt("id"));
			t.setName(rs.getString("name"));
			t.setCity(rs.getString("city"));
			t.setAddress(rs.getString("address"));
			t.setAdhar(rs.getString("adhar"));
			t.setContact(rs.getString("contact"));
			t.setEmail(rs.getString("email"));
			t.setPass(rs.getString("pass"));
			t.setImg(rs.getString("img"));
			
			
			ar.add(t);
			
		}
		
		return ar;
		
		
	}
	
	public boolean edit(Trekker te) throws ClassNotFoundException, SQLException {
		

		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		PreparedStatement p = con.prepareStatement("update trekker set name = ?, city = ?, address = ?, contact = ?, email = ?, pass = ?, img = ? WHERE id = ?;");
			
		p.setString(1, te.getName());
		p.setString(2, te.getCity());
		p.setString(3, te.getAddress());
		p.setString(4, te.getContact());
		p.setString(5, te.getEmail());
		p.setString(6, te.getPass());
		p.setString(7, te.getImg());
		
		p.setInt(8, te.getId());
		
		int re = p.executeUpdate();
		if(re>0) {
			return true;
		}
		else {
			return false;
		}
		
		
		
		
	}

}
