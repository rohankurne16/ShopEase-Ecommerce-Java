package com.TreckTrack.adminDAO;

import java.io.FileWriter;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.sql.SQLException;
import java.sql.Statement;
import java.text.SimpleDateFormat;
import java.util.ArrayList;

import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Product;


public class AllOrderReportDAO {
	
	public ArrayList<Order> report() throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");
		
		Statement stmt = con.createStatement();
		
		ResultSet rs = stmt.executeQuery("Select * from orders");
		
		

		        ArrayList<Order> alorders = new ArrayList<>();

		        while (rs.next()) {
		            Order o = new Order();
		            int orderId = rs.getInt("order_id");
		            o.setId(orderId);
		            o.setTotalAmount(rs.getDouble("total_amount"));
		            o.setOrderDate(rs.getDate("order_date"));
		            o.setStatus(rs.getString("status"));
		          
		            String address = rs.getString("shipping_address") + ", " +
		                             rs.getString("shipping_city") + ", " +
		                             rs.getString("shipping_state") + ", " +
		                             rs.getString("shipping_country") + " - " +
		                             rs.getString("shipping_pincode");
		            o.setAddress(address);

		           
		            PreparedStatement ps2 = con.prepareStatement(
		                "SELECT p.name, p.image, oi.quantity " +
		                "FROM order_items oi " +
		                "JOIN products p ON oi.product_id = p.id " +
		                "WHERE oi.order_id = ?"
		            );
		            ps2.setInt(1, orderId);
		            ResultSet rs2 = ps2.executeQuery();

		            ArrayList<Product> products = new ArrayList<>();
		            while (rs2.next()) {
		                Product p = new Product();
		                p.setName(rs2.getString("name"));
		                p.setImage(rs2.getString("image"));
		                p.setQuantity(rs2.getInt("quantity")); 
		                products.add(p);
		            }
		            o.setProducts(products); 

		            alorders.add(o);        

		            rs2.close();
		            ps2.close();
		        }
				return alorders;
	}
		
	public void exportOrdersToCSV(String filepath) {
	    try {
	        ArrayList<Order> orders = report();

	        FileWriter fw = new FileWriter(filepath);

	        // Header
	        fw.append("Order ID,Order Date,Total Amount,Shipping Address,Product Name,Product Image,Quantity,Status\n");

	        for (Order o : orders) {
	            for (Product p : o.getProducts()) {
	                fw.append(o.getId() + ",");
	                fw.append(o.getOrderDate() + ",");
	                fw.append(o.getTotalAmount() + ",");
	                fw.append("\"" + o.getAddress() + "\",");
	                fw.append("\"" + p.getName() + "\",");
	                fw.append(p.getImage() + ",");
	                fw.append(p.getQuantity() + ",");
	                fw.append(o.getStatus() + "\n"); // ✅ SAME ROW
	            }
	        }

	        fw.flush();
	        fw.close();
	        System.out.println("Orders exported successfully to " + filepath);

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}


}
