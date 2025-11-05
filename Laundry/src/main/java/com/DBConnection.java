package com;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/laundry";
    private static final String USER = "shreyasi";
    private static final String PASS = "shre07";

    // No "throws ClassNotFoundException" needed anymore
    public static Connection getConnection() throws SQLException {
        // No Class.forName() required
        return DriverManager.getConnection(URL, USER, PASS);
    }
}