package com.TreckTrack.Dao;

import java.sql.*;
import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Product;
import com.TreckTrack.bin.Product_Variant;

public class InsertOrderDAO {

	public int add(Order o) throws ClassNotFoundException, SQLException {
	    int orderId;

	    Class.forName("com.mysql.jdbc.Driver");
	    Connection con = DriverManager.getConnection(
	            "jdbc:mysql://localhost:3306/JDBC1", "root", "root");

	    con.setAutoCommit(false); // transaction

	    try {
	       
	        PreparedStatement ps = con.prepareStatement(
	            "INSERT INTO orders (user_id, total_amount, status, shipping_name, " +
	            "shipping_email, shipping_contact, shipping_address, shipping_city, " +
	            "shipping_state, shipping_country, shipping_pincode, payment_method) " +
	            "VALUES (?, ?, 'Pending', ?, ?, ?, ?, ?, ?, ?, ?, ?)",
	            Statement.RETURN_GENERATED_KEYS
	        );

	        ps.setInt(1, o.getUserId());
	        ps.setDouble(2, o.getTotalAmount());
	        ps.setString(3, o.getFullName());
	        ps.setString(4, o.getEmail());
	        ps.setString(5, o.getContact());
	        ps.setString(6, o.getAddress());
	        ps.setString(7, o.getCity());
	        ps.setString(8, o.getState());
	        ps.setString(9, o.getCountry());
	        ps.setString(10, o.getZipCode());
	        ps.setString(11, o.getPaymentMethod());

	        int rows = ps.executeUpdate();
	        if (rows == 0) {
	            con.rollback();
	            return 0;
	        }

	        ResultSet rs = ps.getGeneratedKeys();
	        if (rs.next()) {
	            orderId = rs.getInt(1);
	        } else {
	            con.rollback();
	            return 0;
	        }

	        // 2️⃣ Insert order items with variant info
	        PreparedStatement pm = con.prepareStatement(
	            "INSERT INTO order_items (order_id, product_id, quantity, price, variant_id) " +
	            "VALUES (?, ?, ?, ?, ?)"
	        );

	        for (Product p : o.getProducts()) {
	            pm.setInt(1, orderId);
	            pm.setInt(2, p.getId());
	            pm.setInt(3, p.getQuantity());
	            pm.setDouble(4, p.getPrice());

	            Product_Variant variant = p.getSelectedVariant();
	            if (variant != null) {
	                pm.setInt(5, variant.getVariantId());
	            } else {
	                pm.setNull(5, java.sql.Types.INTEGER);
	            }

	            pm.addBatch();
	        }

	        pm.executeBatch();

	        con.commit();
	        return orderId;

	    } catch (Exception e) {
	        con.rollback();
	        e.printStackTrace();
	        return 0;
	    } finally {
	        con.close();
	    }
	}

    
    public int getordercount() throws ClassNotFoundException, SQLException {
    	
    	Class.forName("com.mysql.jdbc.Driver");
    	
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");
        
        PreparedStatement ps = con.prepareStatement("select count(*) from orders where status = 'Pending'");
        
        ResultSet re = ps.executeQuery();
        
        int count = 0;
        
        while(re.next()) {
        	
        	count = re.getInt(1);
        	
        }
        
        return count;
        
        
        

    	
    }
    
public int getcancledordercount() throws ClassNotFoundException, SQLException {
    	
    	Class.forName("com.mysql.jdbc.Driver");
    	
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");
        
        PreparedStatement ps = con.prepareStatement("select count(*) from orders where status = 'Cancelled'");
        
        ResultSet re = ps.executeQuery();
        
        int cancount = 0;
        
        while(re.next()) {
        	
        	cancount = re.getInt(1);
        	
        }
        
        return cancount;
        
        
        

    	
    }
	
public int getdelivercount() throws ClassNotFoundException, SQLException {
	
	Class.forName("com.mysql.jdbc.Driver");
	
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");
    
    PreparedStatement ps = con.prepareStatement("select count(*) from orders where status = 'Delivered'");
    
    ResultSet re = ps.executeQuery();
    
    int delcount = 0;
    
    while(re.next()) {
    	
    	delcount = re.getInt(1);
    	
    }
    
    return delcount;
    
    
    

	
}

public String getEmailByOrderId(int orderId)
        throws ClassNotFoundException, SQLException {

    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/JDBC1", "root", "root");

    PreparedStatement ps =
        con.prepareStatement("SELECT shipping_email  FROM orders WHERE order_id=?");

    ps.setInt(1, orderId);

    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        return rs.getString("shipping_email");
    }

    return null;
}



}
