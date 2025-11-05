package com;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DbHelper {
    // Single instance of Connection
    private static Connection connection = null;

    // Database configuration (edit these values as per your setup)
    private static final String URL = "jdbc:mysql://localhost:3306/laundry"; // change DB name
    private static final String USER = "root";  // your MySQL username
    private static final String PASSWORD = "shre07"; // your MySQL password
    private static final String DRIVER_CLASS = "com.mysql.cj.jdbc.Driver";

    // Private constructor to prevent instantiation
    private DbHelper() {}

    // Method to get the single connection instance
    public static Connection getConnection() {
        try {
            if (connection == null || connection.isClosed()) {
                Class.forName(DRIVER_CLASS);
                connection = DriverManager.getConnection(URL, USER, PASSWORD);
                System.out.println("✅ Database Connected Successfully!");
            }
        } catch (ClassNotFoundException e) {
            System.err.println("❌ Database Driver not found!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("❌ Error connecting to the database!");
            e.printStackTrace();
        }
        return connection;
    }

    // Optional: Method to close connection safely
    public static void closeConnection() {
        try {
            if (connection != null && !connection.isClosed()) {
                connection.close();
                System.out.println("🔒 Database Connection Closed.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
