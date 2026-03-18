package com.TreckTrack.adminDAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Product;

public class ShowAllOrdersDAO {
	
	 public ArrayList<Order> showall() throws ClassNotFoundException, SQLException {
	        Class.forName("com.mysql.jdbc.Driver");
	        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");

	        Statement st = con.createStatement();
	        ResultSet rs = st.executeQuery("select * from orders where status = 'Pending' ORDER BY order_id DESC");

	        ArrayList<Order> orders = new ArrayList<>();

	        while (rs.next()) {
	            Order o = new Order();
	            o.setId(rs.getInt("order_id"));
	            o.setOrderDate(rs.getDate("order_date"));
	            o.setStatus(rs.getString("status"));
	            o.setTotalAmount(rs.getDouble("total_amount"));
	            
	            o.setFullName(rs.getString("shipping_name"));
	            o.setAddress(rs.getString("shipping_address"));

	            // Fetch products for this order
	            PreparedStatement ps2 = con.prepareStatement(
	                "SELECT p.id, p.name, p.image, oi.quantity, oi.price " +
	                "FROM order_items oi JOIN products p ON oi.product_id = p.id " +
	                "WHERE oi.order_id = ?"
	            );
	            ps2.setInt(1, o.getId());
	            
	            ResultSet rs2 = ps2.executeQuery();

	            ArrayList<Product> products = new ArrayList<>();
	            while (rs2.next()) {
	                Product p = new Product();
	                p.setId(rs2.getInt("id"));
	                p.setName(rs2.getString("name"));
	                p.setImage(rs2.getString("image"));
	                p.setQuantity(rs2.getInt("quantity"));
	                p.setPrice(rs2.getDouble("price"));
	                products.add(p);
	            }

	            o.setProducts(products);
	            orders.add(o);
	        }

	        return orders;
	    }
	    
	    
	    
	    public ArrayList<Order> showallcompleted() throws ClassNotFoundException, SQLException {
	        Class.forName("com.mysql.jdbc.Driver");
	        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");

	        Statement st = con.createStatement();
	        ResultSet rs = st.executeQuery("select * from orders where status = 'Delivered' ORDER BY order_id DESC");

	        ArrayList<Order> orders = new ArrayList<>();

	        while (rs.next()) {
	            Order o = new Order();
	            o.setId(rs.getInt("order_id"));
	            o.setOrderDate(rs.getDate("order_date"));
	            o.setStatus(rs.getString("status"));
	            o.setTotalAmount(rs.getDouble("total_amount"));
	            o.setFullName(rs.getString("shipping_name"));
	            o.setAddress(rs.getString("shipping_address"));

	           PreparedStatement ps2 = con.prepareStatement(
	                "SELECT p.id, p.name, p.image, oi.quantity, oi.price " +
	                "FROM order_items oi JOIN products p ON oi.product_id = p.id " +
	                "WHERE oi.order_id = ?"
	            );
	            ps2.setInt(1, o.getId());
	            ResultSet rs2 = ps2.executeQuery();

	            ArrayList<Product> products = new ArrayList<>();
	            while (rs2.next()) {
	                Product p = new Product();
	                p.setId(rs2.getInt("id"));
	                p.setName(rs2.getString("name"));
	                p.setImage(rs2.getString("image"));
	                p.setQuantity(rs2.getInt("quantity"));
	                p.setPrice(rs2.getDouble("price"));
	                products.add(p);
	            }

	            o.setProducts(products);
	            orders.add(o);
	        }

	        return orders;
	    }

	    
	    public static ArrayList<Order> showallcancelled() throws ClassNotFoundException, SQLException {
	        Class.forName("com.mysql.jdbc.Driver");
	        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");

	        Statement st = con.createStatement();
	        ResultSet rs = st.executeQuery("select * from orders where status = 'Cancelled' ORDER BY order_id DESC");

	        ArrayList<Order> orders = new ArrayList<>();

	        while (rs.next()) {
	            Order o = new Order();
	            o.setId(rs.getInt("order_id"));
	            o.setOrderDate(rs.getDate("order_date"));
	            o.setStatus(rs.getString("status"));
	            o.setTotalAmount(rs.getDouble("total_amount"));
	            o.setFullName(rs.getString("shipping_name"));
	            o.setAddress(rs.getString("shipping_address"));

	           PreparedStatement ps2 = con.prepareStatement(
	                "SELECT p.id, p.name, p.image, oi.quantity, oi.price " +
	                "FROM order_items oi JOIN products p ON oi.product_id = p.id " +
	                "WHERE oi.order_id = ?"
	            );
	            ps2.setInt(1, o.getId());
	            ResultSet rs2 = ps2.executeQuery();

	            ArrayList<Product> products = new ArrayList<>();
	            while (rs2.next()) {
	                Product p = new Product();
	                p.setId(rs2.getInt("id"));
	                p.setName(rs2.getString("name"));
	                p.setImage(rs2.getString("image"));
	                p.setQuantity(rs2.getInt("quantity"));
	                p.setPrice(rs2.getDouble("price"));
	                products.add(p);
	            }

	            o.setProducts(products);
	            orders.add(o);
	        }

	        return orders;
	    }

	    public boolean updatestatus(int order_id) throws ClassNotFoundException, SQLException {
	    	
	    	 Class.forName("com.mysql.jdbc.Driver");
	    	 
	         Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");
	         
	         PreparedStatement ps = con.prepareStatement("update orders set status = 'Delivered' where order_id = ?");
	         
	         ps.setInt(1, order_id);
	         
	         int re = ps.executeUpdate();
	         
	         if(re>0) {
	        	 
	        	 Order o = new Order();
	        	 
	        	
	        	 return true;
	         }
			return false;
	         

	    	
	    }

	


}
