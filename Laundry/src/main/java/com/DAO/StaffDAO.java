package com.DAO;


import com.DbHelper;
import com.model.Staff;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class StaffDAO {

    /**
     * ✅ Check staff login credentials.
     * @param staffId staff_id entered by user
     * @param password password entered by user
     * @return Staff object if credentials are valid, otherwise null
     */
    public Staff validateStaff(String staffId, String password) {
        String sql = "SELECT * FROM staffs WHERE stuff_id = ? AND password = ?";
        Staff staff = null;

        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, staffId);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                staff = new Staff();
                staff.setStaffId(rs.getString("stuff_id"));
                staff.setName(rs.getString("name"));
                staff.setPassword(rs.getString("password"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return staff; // null if invalid login
    }
}
