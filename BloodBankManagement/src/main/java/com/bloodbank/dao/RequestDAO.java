package com.bloodbank.dao;

import com.bloodbank.model.BloodRequest;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RequestDAO {
    private static final String URL = "jdbc:mysql://localhost:3306/bloodbank?useSSL=false&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASS = "root1234";

    public void addRequest(BloodRequest req) throws Exception {
        // Explicitly load the MySQL driver
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        String sql = "INSERT INTO blood_requests (patient_name, blood_group, units, hospital, contact) VALUES (?,?,?,?,?)";
        try (Connection con = DriverManager.getConnection(URL, USER, PASS);
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, req.getPatientName());
            ps.setString(2, req.getBloodGroup());
            ps.setInt(3, req.getUnits());
            ps.setString(4, req.getHospital());
            ps.setString(5, req.getContact());
            ps.executeUpdate();
        }
    }

    public List<BloodRequest> getAllRequests() throws Exception {
        // Explicitly load the MySQL driver
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        List<BloodRequest> list = new ArrayList<>();
        String sql = "SELECT * FROM blood_requests ORDER BY request_date DESC";
        try (Connection con = DriverManager.getConnection(URL, USER, PASS);
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                BloodRequest r = new BloodRequest();
                r.setId(rs.getInt("id"));
                r.setPatientName(rs.getString("patient_name"));
                r.setBloodGroup(rs.getString("blood_group"));
                r.setUnits(rs.getInt("units"));
                r.setHospital(rs.getString("hospital"));
                r.setContact(rs.getString("contact"));
                r.setRequestDate(rs.getString("request_date"));
                r.setStatus(rs.getString("status"));
                list.add(r);
            }
        }
        return list;
    }

    public void updateRequestStatus(int id, String status) throws Exception {
        // Explicitly load the MySQL driver
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        String sql = "UPDATE blood_requests SET status = ? WHERE id = ?";
        try (Connection con = DriverManager.getConnection(URL, USER, PASS);
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            ps.executeUpdate();
        }
    }
}