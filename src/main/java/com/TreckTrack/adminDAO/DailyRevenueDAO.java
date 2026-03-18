package com.TreckTrack.adminDAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.TreckTrack.bin.Drevenue;
import com.TreckTrack.bin.Order;

public class DailyRevenueDAO {
	
	public ArrayList<Drevenue> dailyrevenue() throws ClassNotFoundException, SQLException {
		
		 Class.forName("com.mysql.jdbc.Driver");
	     Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");

	     PreparedStatement ps = con.prepareStatement("SELECT \r\n"
	     		+ "    DATE(order_date) AS order_day,\r\n"
	     		+ "    SUM(total_amount) AS daily_revenue\r\n"
	     		+ "FROM orders\r\n"
	     		+ "WHERE status = 'Delivered'\r\n"
	     		+ "GROUP BY DATE(order_date)\r\n"
	     		+ "ORDER BY order_day;\r\n"
	     		);
	     
	     ResultSet rs = ps.executeQuery();
	     
	     ArrayList<Drevenue> arr = new ArrayList<Drevenue>();
	     
	     while(rs.next()) {
	    	 
	    	 Drevenue dr = new Drevenue();
	    	 
	    	 dr.setDate(rs.getString("order_day"));
	    	 
	    	 dr.setRevenue(rs.getDouble("daily_revenue"));
	    	 
	    	 arr.add(dr);
	    	 
	    	 
	    	 
	    	 
	     }
		
		return arr;

		
	}

}
