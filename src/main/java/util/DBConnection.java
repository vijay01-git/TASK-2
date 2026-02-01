package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DBConnection {
    // REQUIRED: Change these to match your local MySQL settings
    private static final String URL = "jdbc:mysql://localhost:3306/ironlady";
    private static final String USER = "root";
    private static final String PASSWORD = "root"; // Add your password here

    static {
        try {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
            } catch (ClassNotFoundException e) {
                // Fallback for older drivers
                Class.forName("com.mysql.jdbc.Driver");
            }
            System.out.println("MySQL Driver loaded successfully.");
        } catch (ClassNotFoundException e) {
            System.err.println("FATAL: MySQL Driver not found! Ensure the JAR is in WEB-INF/lib and Build Path.");
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
