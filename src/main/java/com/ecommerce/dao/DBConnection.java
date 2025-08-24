
package com.ecommerce.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    private static final String DB_URL  = "jdbc:mysql://localhost:3307/ecommerce_db";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "9899";

    private static Connection conn;

    public static Connection getConnection() throws Exception {
        if (conn == null || conn.isClosed()) {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
        }
        return conn;
    }
}

