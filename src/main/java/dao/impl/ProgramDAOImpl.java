package dao.impl;

import dao.ProgramDAO;
import model.Program;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProgramDAOImpl implements ProgramDAO {

    @Override
    public void addProgram(Program program) {
        String sql = "INSERT INTO programs (program_name, description, duration, fees, start_date, status) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, program.getProgramName());
            ps.setString(2, program.getDescription());
            ps.setString(3, program.getDuration());
            ps.setDouble(4, program.getFees());
            ps.setString(5, program.getStartDate());
            ps.setString(6, program.getStatus());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Program getProgramById(int id) {
        String sql = "SELECT * FROM programs WHERE program_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Program(
                        rs.getInt("program_id"),
                        rs.getString("program_name"),
                        rs.getString("description"),
                        rs.getString("duration"),
                        rs.getDouble("fees"),
                        rs.getString("start_date"),
                        rs.getString("status")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<Program> getAllPrograms() {
        List<Program> programs = new ArrayList<>();
        String sql = "SELECT * FROM programs";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                programs.add(new Program(
                    rs.getInt("program_id"),
                    rs.getString("program_name"),
                    rs.getString("description"),
                    rs.getString("duration"),
                    rs.getDouble("fees"),
                    rs.getString("start_date"),
                    rs.getString("status")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return programs;
    }

    @Override
    public void updateProgram(Program program) {
        String sql = "UPDATE programs SET program_name = ?, description = ?, duration = ?, fees = ?, start_date = ?, status = ? WHERE program_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, program.getProgramName());
            ps.setString(2, program.getDescription());
            ps.setString(3, program.getDuration());
            ps.setDouble(4, program.getFees());
            ps.setString(5, program.getStartDate());
            ps.setString(6, program.getStatus());
            ps.setInt(7, program.getProgramId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteProgram(int id) {
        String sql = "DELETE FROM programs WHERE program_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
