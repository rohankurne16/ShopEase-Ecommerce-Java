package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.TreckTrack.bin.Trekker;

public class LoginDAO {

    private static final String URL = "jdbc:mysql://localhost:3306/JDBC1";
    private static final String USER = "root";
    private static final String PASS = "root";

    public Trekker login(String email, String password) {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
        	
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASS);

            ps = con.prepareStatement("SELECT * FROM trekker WHERE email=? AND pass=?");
            ps.setString(1, email);
            ps.setString(2, password);

            rs = ps.executeQuery();

            if (rs.next()) {

               

              
                PreparedStatement psUpdate = con.prepareStatement("UPDATE trekker SET login_status = true WHERE id = ?");
                
                int id = rs.getInt("id");
                psUpdate.setInt(1, id);
                psUpdate.executeUpdate();

              
                Trekker user = new Trekker();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setContact(rs.getString("contact"));
                user.setAdhar(rs.getString("adhar"));
                user.setCity(rs.getString("city"));
                user.setAddress(rs.getString("address"));
                user.setImg(rs.getString("img"));
                user.setPass(rs.getString("pass"));
                user.setCountry(rs.getString("country"));
                user.setState(rs.getString("state"));
                user.setPincode(rs.getString("pincode"));

                logintable(user);
                return user;
            }

        } catch (Exception e) {
            e.printStackTrace();
        } 

        return null;
    }

    public void logintable(Trekker t) throws Exception {
        Class.forName("com.mysql.jdbc.Driver");
        try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {
            PreparedStatement p = con.prepareStatement(
                "insert into login(name,email,login_date,login_time) VALUES(?,?,CURDATE(),CURTIME())"
            );
            p.setString(1, t.getName());
            p.setString(2, t.getEmail());
            p.executeUpdate();
            p.close();
        }
    }
}
