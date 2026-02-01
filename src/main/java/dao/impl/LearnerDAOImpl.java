package dao.impl;

import dao.LearnerDAO;
import model.Learner;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LearnerDAOImpl implements LearnerDAO {

    @Override
    public void addLearner(Learner learner) {
        String sql = "INSERT INTO learners (name, email, experience_level, enrolled_program, enrolled_date, enrollment_status) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, learner.getName());
            ps.setString(2, learner.getEmail());
            ps.setString(3, learner.getExperienceLevel());
            ps.setInt(4, learner.getEnrolledProgram());
            ps.setString(5, learner.getEnrolledDate());
            ps.setString(6, learner.getEnrollmentStatus());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Learner getLearnerById(int id) {
        String sql = "SELECT l.*, p.program_name FROM learners l LEFT JOIN programs p ON l.enrolled_program = p.program_id WHERE l.learner_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Learner learner = new Learner(
                        rs.getInt("learner_id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("experience_level"),
                        rs.getInt("enrolled_program"),
                        rs.getString("enrolled_date"),
                        rs.getString("enrollment_status")
                    );
                    learner.setProgramName(rs.getString("program_name"));
                    return learner;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<Learner> getAllLearners() {
        List<Learner> learners = new ArrayList<>();
        String sql = "SELECT l.*, p.program_name FROM learners l LEFT JOIN programs p ON l.enrolled_program = p.program_id";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Learner learner = new Learner(
                    rs.getInt("learner_id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("experience_level"),
                    rs.getInt("enrolled_program"),
                    rs.getString("enrolled_date"),
                    rs.getString("enrollment_status")
                );
                learner.setProgramName(rs.getString("program_name"));
                learners.add(learner);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return learners;
    }

    @Override
    public void updateLearner(Learner learner) {
        String sql = "UPDATE learners SET name = ?, email = ?, experience_level = ?, enrolled_program = ?, enrolled_date = ?, enrollment_status = ? WHERE learner_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, learner.getName());
            ps.setString(2, learner.getEmail());
            ps.setString(3, learner.getExperienceLevel());
            ps.setInt(4, learner.getEnrolledProgram());
            ps.setString(5, learner.getEnrolledDate());
            ps.setString(6, learner.getEnrollmentStatus());
            ps.setInt(7, learner.getLearnerId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteLearner(int id) {
        String sql = "DELETE FROM learners WHERE learner_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
