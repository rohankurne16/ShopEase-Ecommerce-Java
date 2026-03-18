package com.TreckTrack.Dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.TreckTrack.bin.Product;
import com.TreckTrack.bin.Product_Variant;
import com.TreckTrack.bin.Product_images;

public class ShowDetailsDAO {

    public Product showdetails(int pid) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/JDBC1",
            "root",
            "root"
        );

        
        String sql = """
            SELECT 
                p.id AS product_id,
                p.name AS product_name,
                p.description AS product_description,
                p.category AS product_category,
                p.image AS product_image,
                v.variant_id,
                v.size,
                v.color,
                v.stock,
                v.price AS variant_price,  -- Get price from variant table
                v.status
            FROM products p
            LEFT JOIN product_variant v ON p.id = v.product_id
            WHERE p.id = ?
            ORDER BY v.variant_id
        """;

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, pid);

        ResultSet rs = ps.executeQuery();

        Product product = null;
        List<Product_Variant> variants = new ArrayList<>();

        while (rs.next()) {
            if (product == null) {
                product = new Product();
                product.setId(rs.getInt("product_id"));
                product.setName(rs.getString("product_name"));
                product.setDescription(rs.getString("product_description"));
                product.setCategory(rs.getString("product_category"));
                product.setImage(rs.getString("product_image"));
                // Set a base price from first variant (will be overridden if variants exist)
                product.setPrice(rs.getDouble("variant_price"));
            }

            if (rs.getInt("variant_id") != 0) {
                Product_Variant pv = new Product_Variant();
                pv.setVariantId(rs.getInt("variant_id"));
                pv.setSize(rs.getString("size"));
                pv.setColor(rs.getString("color"));
                pv.setStock(rs.getInt("stock"));
                pv.setPrice(rs.getDouble("variant_price"));  // Set variant-specific price
              
                
                variants.add(pv);
            }
        }

        if (product != null) {
            product.setVariants(variants);
        }

        rs.close();
        ps.close();
        con.close();

        return product;
    }
    
    public List<Product_images> getProductImages(int vid) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/JDBC1", "root", "root"
        );

        String sql = "SELECT * FROM product_variant_images WHERE variant_id = ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, vid);
        ResultSet rs = ps.executeQuery();

        List<Product_images> images = new ArrayList<>();
        while(rs.next()) {
            Product_images img = new Product_images();
            img.setId(rs.getInt("image_id"));
            img.setProductId(rs.getInt("variant_id"));
            img.setImageUrl(rs.getString("image_url"));
            images.add(img);
        }

        rs.close();
        ps.close();
        con.close();
        return images;
    }
}