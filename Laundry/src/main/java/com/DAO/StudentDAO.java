package com.DAO;


import com.DbHelper;
import com.model.Student;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class StudentDAO {

    /**
     * ✅ Validate student credentials.
     * @param regNo student's registration number
     * @param password student's password
     * @return Student object if valid credentials, else null
     */
    public Student validateStudent(String regNo, String password) {
        String sql = "SELECT * FROM students WHERE reg_no = ? AND password = ?";
        Student student = null;

        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, regNo);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    student = new Student();
                    student.setRegNo(rs.getString("reg_no"));
                    student.setName(rs.getString("name"));
                    student.setStudentsBlock(rs.getString("students_block"));
                    student.setWashRemaining(rs.getInt("wash_remaining"));
                    student.setPassword(rs.getString("password"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return student; // null if credentials invalid
    }
    
    public boolean updateWashCount(String regNo, int updatedCount) {
        String sql = "UPDATE students SET wash_remaining = ? WHERE reg_no = ?";
        boolean updated = false;

        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, updatedCount);
            ps.setString(2, regNo);

            int rows = ps.executeUpdate();
            updated = (rows > 0);

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return updated;
    }
}
