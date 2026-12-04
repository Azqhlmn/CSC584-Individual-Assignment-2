package com.csc584.dao;

import com.csc584.model.ProfileBean;
import com.csc584.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProfileDAO {

    // CREATE
    public boolean insertProfile(ProfileBean p) throws SQLException {
        String sql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getStudentID());
            ps.setString(2, p.getName());
            ps.setString(3, p.getProgramme());
            ps.setString(4, p.getEmail());
            ps.setString(5, p.getHobbies());
            ps.setString(6, p.getIntroduction());
            return ps.executeUpdate() > 0;
        }
    }

    // READ one
    public ProfileBean getProfileById(String studentID) throws SQLException {
        String sql = "SELECT * FROM Profile WHERE studentID = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, studentID);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public boolean exists(String studentID) throws SQLException {
        return getProfileById(studentID) != null;
    }

    // READ all + SEARCH + FILTER
    public List<ProfileBean> findProfiles(String keyword, String searchBy,
                                          String programme, String hobby) throws SQLException {
        StringBuilder sql = new StringBuilder("SELECT * FROM Profile WHERE 1=1");
        List<String> params = new ArrayList<>();

        if (notEmpty(keyword)) {
            String like = "%" + keyword.trim().toLowerCase() + "%";
            if ("id".equals(searchBy)) {
                sql.append(" AND LOWER(studentID) LIKE ?");
                params.add(like);
            } else if ("name".equals(searchBy)) {
                sql.append(" AND LOWER(name) LIKE ?");
                params.add(like);
            } else {
                sql.append(" AND (LOWER(studentID) LIKE ? OR LOWER(name) LIKE ?)");
                params.add(like);
                params.add(like);
            }
        }
        if (notEmpty(programme)) {
            sql.append(" AND programme = ?");
            params.add(programme.trim());
        }
        if (notEmpty(hobby)) {
            sql.append(" AND LOWER(hobbies) LIKE ?");
            params.add("%" + hobby.trim().toLowerCase() + "%");
        }
        sql.append(" ORDER BY createdAt DESC");

        List<ProfileBean> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setString(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        }
        return list;
    }

    public List<String> getAllProgrammes() throws SQLException {
        List<String> list = new ArrayList<>();
        String sql = "SELECT DISTINCT programme FROM Profile ORDER BY programme";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(rs.getString(1));
        }
        return list;
    }

    public int countProfiles() throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM Profile");
             ResultSet rs = ps.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    // UPDATE
    public boolean updateProfile(ProfileBean p) throws SQLException {
        String sql = "UPDATE Profile SET name = ?, programme = ?, email = ?, hobbies = ?, introduction = ? "
                   + "WHERE studentID = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getProgramme());
            ps.setString(3, p.getEmail());
            ps.setString(4, p.getHobbies());
            ps.setString(5, p.getIntroduction());
            ps.setString(6, p.getStudentID());
            return ps.executeUpdate() > 0;
        }
    }

    // DELETE
    public boolean deleteProfile(String studentID) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM Profile WHERE studentID = ?")) {
            ps.setString(1, studentID);
            return ps.executeUpdate() > 0;
        }
    }

    private ProfileBean mapRow(ResultSet rs) throws SQLException {
        ProfileBean p = new ProfileBean();
        p.setStudentID(rs.getString("studentID"));
        p.setName(rs.getString("name"));
        p.setProgramme(rs.getString("programme"));
        p.setEmail(rs.getString("email"));
        p.setHobbies(rs.getString("hobbies"));
        p.setIntroduction(rs.getString("introduction"));
        p.setCreatedAt(rs.getTimestamp("createdAt"));
        return p;
    }

    private boolean notEmpty(String s) {
        return s != null && !s.trim().isEmpty();
    }
}