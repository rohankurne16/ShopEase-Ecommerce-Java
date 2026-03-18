package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.TreckTrack.bin.Trekker;


public class RegisterDAO {
	
		
		public boolean check(Trekker t) throws ClassNotFoundException, SQLException {
			
			Class.forName("com.mysql.jdbc.Driver");
			
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
			
			PreparedStatement ps = con.prepareStatement("select * from trekker where email=?");
			
			ps.setString(1, t.getEmail());
			
			ResultSet re = ps.executeQuery();
			
			while(re.next()) {
				
				return true;
				
			}
						
				return false;
		
		}
		
		public boolean insert(Trekker t) throws ClassNotFoundException, SQLException {
			
			Class.forName("com.mysql.jdbc.Driver");
			
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
			
			
			PreparedStatement ps = con.prepareStatement("insert into trekker( name, city, address, adhar, contact, email, pass, registration_date,registration_time,img,country,state,pincode) values ( ?, ?, ?, ?, ?, ?, ?, CURDATE(),CURTIME(),?,?,?,?)");
			
			
			
			ps.setString(1, t.getName());
			ps.setString(2, t.getCity());
			ps.setString(3, t.getAddress());
			ps.setString(4, t.getAdhar());
			ps.setString(5, t.getContact());
			ps.setString(6, t.getEmail());
			ps.setString(7, t.getPass());
			ps.setString(8, t.getImg());
			ps.setString(9, t.getCountry());
			ps.setString(10, t.getState());
			ps.setString(11, t.getPincode());
			
			
			int rs = ps.executeUpdate();
			
			if(rs>0) {
				
				return true;
				
			}
			else {
				
				return false;
				
			}
			
			
		}
		
		public int getcount() throws ClassNotFoundException, SQLException {
			
			Class.forName("com.mysql.jdbc.Driver");
			
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
			
			PreparedStatement ps = con.prepareStatement("select count(*) from trekker");
			 
			ResultSet rs = ps.executeQuery();
			
			int count = 0;
			
			while(rs.next()) {
				
				count = rs.getInt(1); 
				
				
			}
			return count;
			
			
			
			
			
		}
	}
		    
		




