package com.bloodbank.dao;

import com.bloodbank.model.Donor;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DonorDAO {
    private static final String URL = "jdbc:mysql://localhost:3306/bloodbank?useSSL=false&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASS = "root1234"; 

    public void addDonor(Donor donor) throws Exception {
        // 1. Manually load the driver class
        Class.forName("com.mysql.cj.jdbc.Driver"); 
        
        String sql = "INSERT INTO donors (name, blood_group, age, gender, contact, address, last_donation_date, city) VALUES (?,?,?,?,?,?,?,?)";
        try (Connection con = DriverManager.getConnection(URL, USER, PASS);
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, donor.getName());
            ps.setString(2, donor.getBloodGroup());
            ps.setInt(3, donor.getAge());
            ps.setString(4, donor.getGender());
            ps.setString(5, donor.getContact());
            ps.setString(6, donor.getAddress());
            ps.setString(7, donor.getLastDonationDate());
            ps.setString(8, donor.getCity());
            ps.executeUpdate();
        }
    }

    public List<Donor> getAllDonors() throws Exception {
        // 1. Manually load the driver class
        Class.forName("com.mysql.cj.jdbc.Driver"); 
        
        List<Donor> list = new ArrayList<>();
        String sql = "SELECT * FROM donors ORDER BY registered_date DESC";
        try (Connection con = DriverManager.getConnection(URL, USER, PASS);
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Donor d = new Donor();
                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setBloodGroup(rs.getString("blood_group"));
                d.setAge(rs.getInt("age"));
                d.setGender(rs.getString("gender"));
                d.setContact(rs.getString("contact"));
                d.setAddress(rs.getString("address"));
                d.setLastDonationDate(rs.getString("last_donation_date"));
                d.setCity(rs.getString("city"));
                d.setRegisteredDate(rs.getString("registered_date"));
                list.add(d);
            }
        }
        return list;
    }
}