package com.DAO;
import com.DbHelper;
import com.DTO.WashRequestDTO;
import com.model.WashRequest;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class WashRequestDAO {

    // ✅ 1. Fetch all wash requests by a student's registration number
    public List<WashRequest> getRequestsByStudent(String regNo) {
        List<WashRequest> list = new ArrayList<>();
        String sql = "SELECT * FROM wash_request WHERE reg_no = ? ORDER BY date_submitted DESC";

        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, regNo);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                WashRequest wr = new WashRequest();
                wr.setRegNo(rs.getString("reg_no"));
                wr.setNoOfClothes(rs.getInt("no_of_clothes"));
                wr.setToken(rs.getString("token"));
                wr.setDateSubmitted(rs.getTimestamp("date_submitted"));
                wr.setDateReceived(rs.getTimestamp("date_received"));
                wr.setStatus(rs.getString("status"));
                list.add(wr);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // ✅ 2. Update wash request by student (e.g., modify clothes count or resubmit)
    public boolean updateWashRequestByStudent(String regNo, int newClothes, String newStatus) {
        String sql = "UPDATE wash_request SET no_of_clothes = ?, status = ? WHERE reg_no = ? AND status != 'Completed'";
        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, newClothes);
            ps.setString(2, newStatus);
            ps.setString(3, regNo);

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
 // ✅ 6. Fetch all wash requests for a given block (A, B, C, D)
    public List<WashRequest> getRequestsByBlock(String blockName) {
        List<WashRequest> list = new ArrayList<>();

        String sql = """
            SELECT wr.* 
            FROM wash_request wr
            JOIN students s ON wr.reg_no = s.reg_no
            WHERE s.students_block = ?
            ORDER BY wr.date_submitted DESC
        """;

        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, blockName);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    WashRequest wr = new WashRequest();
                    wr.setRegNo(rs.getString("reg_no"));
                    wr.setNoOfClothes(rs.getInt("no_of_clothes"));
                    wr.setToken(rs.getString("token"));
                    wr.setDateSubmitted(rs.getTimestamp("date_submitted"));
                    wr.setDateReceived(rs.getTimestamp("date_received"));
                    wr.setStatus(rs.getString("status"));
                    list.add(wr);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }


    // ✅ 3. Mark wash as completed by staff
    public boolean markWashCompleted(String regNo, String token) {
        String sql = "UPDATE wash_request SET status = 'Completed', date_received = CURRENT_TIMESTAMP WHERE reg_no = ? AND token = ?";
        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, regNo);
            ps.setString(2, token);

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // ✅ 4. Get all wash requests yet to be received by students
    public List<WashRequest> getPendingReceives() {
        List<WashRequest> list = new ArrayList<>();
        String sql = "SELECT * FROM wash_request WHERE status != 'Completed' ORDER BY date_submitted DESC";

        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                WashRequest wr = new WashRequest();
                wr.setRegNo(rs.getString("reg_no"));
                wr.setNoOfClothes(rs.getInt("no_of_clothes"));
                wr.setToken(rs.getString("token"));
                wr.setDateSubmitted(rs.getTimestamp("date_submitted"));
                wr.setDateReceived(rs.getTimestamp("date_received"));
                wr.setStatus(rs.getString("status"));
                list.add(wr);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    public WashRequest getPendingRequestByStudent(String regNo) {
        String sql = "SELECT * FROM wash_request WHERE reg_no = ? AND (status = 'PENDING' OR status = 'IN PROGRESS')";
        WashRequest wr = null;

        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, regNo);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                wr = new WashRequest();
                wr.setRegNo(rs.getString("reg_no"));
                wr.setToken(rs.getString("token"));
                wr.setNoOfClothes(rs.getInt("no_of_clothes"));
                wr.setStatus(rs.getString("status"));
                wr.setDateSubmitted(rs.getTimestamp("date_submitted"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return wr;
    }


    // ✅ 5. Optional: Add new wash request (for students submitting)
    public boolean addWashRequest(WashRequest wr) {
        String sql = "INSERT INTO wash_request (reg_no, no_of_clothes, token, status) VALUES (?, ?, ?, ?)";
        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, wr.getRegNo());
            ps.setInt(2, wr.getNoOfClothes());
            ps.setString(3, wr.getToken());
            ps.setString(4, wr.getStatus());

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    public List<WashRequestDTO> getAllWashRequests(String blockFilter, String statusFilter) {
        List<WashRequestDTO> list = new ArrayList<>();

        String sql = """
            SELECT wr.reg_no, s.name AS student_name, s.students_block AS block,
                   wr.no_of_clothes, wr.token, wr.date_submitted, wr.date_received, wr.status
            FROM wash_request wr
            JOIN students s ON wr.reg_no = s.reg_no
            WHERE wr.status = ? AND s.students_block = ?
            ORDER BY wr.date_submitted DESC
        """;

        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            // ✅ Parameter indexes start from 1, not 0
            ps.setString(1, statusFilter.toUpperCase());
            ps.setString(2, blockFilter);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                WashRequestDTO dto = new WashRequestDTO();
                dto.setRegNo(rs.getString("reg_no"));
                dto.setStudentName(rs.getString("student_name"));
                dto.setBlock(rs.getString("block"));
                dto.setNoOfClothes(rs.getInt("no_of_clothes"));
                dto.setToken(rs.getString("token"));
                dto.setDateSubmitted(rs.getTimestamp("date_submitted"));
                dto.setDateReceived(rs.getTimestamp("date_received"));
                dto.setStatus(rs.getString("status"));
                list.add(dto);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
    public List<WashRequest> getCompletedWashRequestsByStudent(String regNo) {
        List<WashRequest> list = new ArrayList<>();
        String sql = "SELECT * FROM wash_request WHERE reg_no = ? AND status = 'COMPLETED' ORDER BY date_submitted DESC";

        try (Connection conn = DbHelper.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, regNo);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                WashRequest wr = new WashRequest();
                wr.setRegNo(rs.getString("reg_no"));
                wr.setToken(rs.getString("token"));
                wr.setNoOfClothes(rs.getInt("no_of_clothes"));
                wr.setStatus(rs.getString("status"));
                wr.setDateSubmitted(rs.getTimestamp("date_submitted"));
                wr.setDateReceived(rs.getTimestamp("date_received"));
                list.add(wr);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }


    public boolean updateStatus(String regNo, String newStatus) {
        String sql;

        // If completed, also set date_received = current timestamp
        if ("COMPLETED".equalsIgnoreCase(newStatus)) {
            sql = "UPDATE wash_request SET status = ?, date_received = NOW() WHERE reg_no = ?";
        } else {
            sql = "UPDATE wash_request SET status = ? WHERE reg_no = ?";
        }

        try (Connection con = DbHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, newStatus.toUpperCase());
            ps.setString(2, regNo);

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }


     
   


}
