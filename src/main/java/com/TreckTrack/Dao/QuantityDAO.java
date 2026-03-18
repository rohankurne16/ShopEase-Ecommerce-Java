package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class QuantityDAO {

	
	public boolean increaseqty(int vid) throws ClassNotFoundException, SQLException {
		
		  Class.forName("com.mysql.jdbc.Driver");
		  
	      Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");
	      PreparedStatement ps = con.prepareStatement(
	    		    "UPDATE cart SET quantity = quantity + 1 WHERE variant_id = ?"
	    		);

	      ps.setInt(1, vid);
	      
	      int re = ps.executeUpdate();
	      if(re>0) {
	    	  return true;
	      }
	      return false;
	    
	}
	
	public boolean decreaseqty(int vid) throws ClassNotFoundException, SQLException {
		
		  Class.forName("com.mysql.jdbc.Driver");
		  
	      Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");
	      
	      PreparedStatement ps = con.prepareStatement(
	    		    "UPDATE cart SET quantity = quantity - 1 WHERE variant_id = ? "
	    		);

	      ps.setInt(1, vid);
	      
	      int rs = ps.executeUpdate();
	      if(rs>0) {
	    	  return true;
	      }
	      return false;
	    
	}

	
}
