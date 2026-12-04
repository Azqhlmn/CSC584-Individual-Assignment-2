package com.csc584.model;

import java.io.Serializable;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class ProfileBean implements Serializable {

    private static final long serialVersionUID = 1L;

    private String studentID;
    private String name;
    private String programme;
    private String email;
    private String hobbies;
    private String introduction;
    private Timestamp createdAt;

    public ProfileBean() {
    }

    public ProfileBean(String studentID, String name, String programme,
                       String email, String hobbies, String introduction) {
        this.studentID = studentID;
        this.name = name;
        this.programme = programme;
        this.email = email;
        this.hobbies = hobbies;
        this.introduction = introduction;
    }

    public String getStudentID() { return studentID; }
    public void setStudentID(String studentID) { this.studentID = studentID; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getProgramme() { return programme; }
    public void setProgramme(String programme) { this.programme = programme; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getHobbies() { return hobbies; }
    public void setHobbies(String hobbies) { this.hobbies = hobbies; }

    public String getIntroduction() { return introduction; }
    public void setIntroduction(String introduction) { this.introduction = introduction; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    /** Initials for the avatar circle, e.g. "Nur Aisyah" -> "NA" */
    public String getInitials() {
        if (name == null || name.trim().isEmpty()) return "?";
        String[] parts = name.trim().split("\\s+");
        String first = parts[0].substring(0, 1);
        String second = parts.length > 1 ? parts[1].substring(0, 1) : "";
        return (first + second).toUpperCase();
    }

    /** Hobbies as an array so JSP can show each one as a chip */
    public String[] getHobbyList() {
        if (hobbies == null || hobbies.trim().isEmpty()) return new String[0];
        List<String> list = new ArrayList<>();
        for (String h : hobbies.split(",")) {
            if (!h.trim().isEmpty()) list.add(h.trim());
        }
        return list.toArray(new String[0]);
    }
}