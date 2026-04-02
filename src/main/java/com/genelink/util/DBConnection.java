package com.genelink.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getOracleConnection() throws Exception {
        // Topic 3.1: Loading the Oracle JDBC Driver
        Class.forName("oracle.jdbc.driver.OracleDriver");
        
        // Update 'your_password' with your actual Oracle password
        String url = "jdbc:oracle:thin:@localhost:1521:xe";
        return DriverManager.getConnection(url, "system", "system123");
    }
}