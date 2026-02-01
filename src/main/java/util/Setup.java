package util;

import java.sql.Connection;
import java.sql.Statement;
import java.sql.SQLException;

public class Setup {
    public static void main(String[] args) {
        System.out.println("Starting MySQL Database Setup...");
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            
            System.out.println("Connecting to MySQL database...");
            
            // Programs table
            stmt.execute("CREATE TABLE IF NOT EXISTS programs (" +
                    "program_id INT PRIMARY KEY AUTO_INCREMENT, " +
                    "program_name VARCHAR(255) NOT NULL, " +
                    "description TEXT, " +
                    "duration VARCHAR(100), " +
                    "fees DECIMAL(10, 2) DEFAULT 0.0, " +
                    "start_date VARCHAR(50), " +
                    "status VARCHAR(50) DEFAULT 'Active')");

            // Learners table
            stmt.execute("CREATE TABLE IF NOT EXISTS learners (" +
                    "learner_id INT PRIMARY KEY AUTO_INCREMENT, " +
                    "name VARCHAR(255) NOT NULL, " +
                    "email VARCHAR(255) UNIQUE NOT NULL, " +
                    "experience_level VARCHAR(100), " +
                    "enrolled_program INT, " +
                    "enrolled_date VARCHAR(50), " +
                    "enrollment_status VARCHAR(50) DEFAULT 'Enrolled', " +
                    "CONSTRAINT fk_program FOREIGN KEY (enrolled_program) REFERENCES programs(program_id) ON DELETE SET NULL)");
            
            System.out.println("MySQL Tables 'programs' and 'learners' have been initialized.");
            
            // Seed initial programs if empty
            try (java.sql.ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM programs")) {
                if (rs.next() && rs.getInt(1) == 0) {
                    stmt.execute("INSERT INTO programs (program_name, description, duration, fees, start_date, status) VALUES " +
                            "('Executive Leadership', 'Advanced leadership training for aspiring executives.', '6 Months', 45000.0, '2026-03-01', 'Active'), " +
                            "('Tech Mastery', 'Intensive full-stack development program.', '4 Months', 35000.0, '2026-04-15', 'Active'), " +
                            "('Business Automation', 'Learn to automate internal business processes.', '3 Months', 25000.0, '2026-05-20', 'Active')");
                    System.out.println("Sample programs seeded successfully.");
                }
            }
            
        } catch (SQLException e) {
            System.err.println("MySQL initialization failed! Ensure you have created the 'ironlady' database and provided correct credentials in DBConnection.java.");
            e.printStackTrace();
        }
    }
}
