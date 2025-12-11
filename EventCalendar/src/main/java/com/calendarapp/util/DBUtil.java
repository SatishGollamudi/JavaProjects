package com.calendarapp.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtil {
    // Update DB name to match your project
    private static final String URL = 
        "jdbc:mysql://localhost:3306/calendar_db?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "satish123";

    public static Connection getConnection() throws Exception {
        // Explicitly load the MySQL driver (safe practice)
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
