package com.TreckTrack.adminDAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Product;

public class ShowUserHistoryDAO {

    public ArrayList<Order> showhistory(int user_id) throws ClassNotFoundException, SQLException {

        Class.forName("com.mysql.jdbc.Driver");

        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");

        PreparedStatement ps = con.prepareStatement("select * from orders WHERE user_id = ?");

        ps.setInt(1, user_id);
        
        ResultSet rs = ps.executeQuery();

        ArrayList<Order> orderlist = new ArrayList<>();

        while (rs.next()) {

            Order o = new Order();
            
            int orderId = rs.getInt("order_id");  
            o.setId(orderId);
            o.setTotalAmount(rs.getDouble("total_amount"));
            o.setOrderDate(rs.getDate("order_date"));
            o.setState(rs.getString("status"));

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
            orderlist.add(o);        

            rs2.close();
            ps2.close();
        }

        rs.close();
        ps.close();
        con.close();

        return orderlist; 
    }
}
