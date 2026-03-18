package com.TreckTrack.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import com.TreckTrack.bin.Trekker;

public class LogoutDAO {

    public void logouttable(Trekker t) throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/JDBC1","root","root");

        PreparedStatement p = con.prepareStatement("UPDATE login SET logout_date=CURDATE(), logout_time=CURTIME() WHERE email=? AND logout_time IS NULL");

        
        p.setString(1, t.getEmail());
        p.executeUpdate();
        
        p.close();
        con.close();
    }
}
