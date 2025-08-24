
package com.ecommerce.dao;

import java.sql.*;
import com.ecommerce.model.Admin;

public class AdminDAO {
    public boolean register(Admin a) throws Exception {
        String sql = "INSERT INTO admins(name,email,password) VALUES(?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, a.getName());
            ps.setString(2, a.getEmail());
            ps.setString(3, a.getPassword());
            return ps.executeUpdate() == 1;
        }
    }

    public Admin login(String email, String password) throws Exception {
        String sql = "SELECT id,name,email,password FROM admins WHERE email=? AND password=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Admin a = new Admin();
                    a.setId(rs.getInt("id"));
                    a.setName(rs.getString("name"));
                    a.setEmail(rs.getString("email"));
                    a.setPassword(rs.getString("password"));                    
                    return a;
                }
                return null;
            }
        }
    }
}

