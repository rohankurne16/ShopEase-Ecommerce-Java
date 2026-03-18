package com.TreckTrack.Dao;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Product;
import com.TreckTrack.bin.Product_Variant;

public class ShowMyOrderDAO {

    public ArrayList<Order> showmydel(int userId ) throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");

        
        PreparedStatement ps = con.prepareStatement("SELECT * FROM orders  WHERE user_id = ? and status = 'Delivered' ");
        ps.setInt(1, userId);
       
        
        
        ResultSet rs = ps.executeQuery();

        ArrayList<Order> orders = new ArrayList<>();

        while (rs.next()) {
            Order o = new Order();
            o.setId(rs.getInt("order_id"));
            o.setOrderDate(rs.getDate("order_date"));
            o.setStatus(rs.getString("status"));
            o.setTotalAmount(rs.getDouble("total_amount"));
           

           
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
    
    
    public ArrayList<Order> showmycan(int userId ) throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");

       
        PreparedStatement ps = con.prepareStatement("SELECT * FROM orders  WHERE user_id = ? and status = 'Cancelled'");
        
        ps.setInt(1, userId);
       
        
        
        ResultSet rs = ps.executeQuery();

        ArrayList<Order> orders = new ArrayList<>();

        while (rs.next()) {
            Order o = new Order();
            o.setId(rs.getInt("order_id"));
            o.setOrderDate(rs.getDate("order_date"));
            o.setStatus(rs.getString("status"));
            o.setTotalAmount(rs.getDouble("total_amount"));
           

           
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
    
    
    public ArrayList<Order> showmypendingorders(int userId) throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1", "root", "root");

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM orders WHERE user_id = ? AND status = 'Pending'"
        );
        ps.setInt(1, userId);

        ResultSet rs = ps.executeQuery();
        ArrayList<Order> orders = new ArrayList<>();

        while (rs.next()) {
            Order o = new Order();
            o.setId(rs.getInt("order_id"));
            o.setOrderDate(rs.getDate("order_date"));
            o.setStatus(rs.getString("status"));
            o.setTotalAmount(rs.getDouble("total_amount"));

            // Fetch products with correct variant
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT " +
                "p.id, p.name, p.image, oi.quantity, oi.price, " +
                "pv.color, pv.size " +
                "FROM order_items oi " +
                "JOIN products p ON oi.product_id = p.id " +
                "LEFT JOIN product_variant pv ON pv.variant_id = oi.variant_id " +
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
                p.setColor(rs2.getString("color"));
                p.setSize(rs2.getString("size"));

                products.add(p);
            }

            o.setProducts(products);
            orders.add(o);
        }

        return orders;
    }

}   
    
    
   