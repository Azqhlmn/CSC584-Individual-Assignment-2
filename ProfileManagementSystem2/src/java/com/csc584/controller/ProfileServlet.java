package com.csc584.controller;

import com.csc584.dao.ProfileDAO;
import com.csc584.model.ProfileBean;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    private final ProfileDAO dao = new ProfileDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "view": showProfile(request, response); break;
                case "edit": showEditForm(request, response); break;
                default:     listProfiles(request, response);
            }
        } catch (SQLException e) {
            showDbError(request, response, e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if (action == null) action = "add";

        try {
            switch (action) {
                case "update": updateProfile(request, response); break;
                case "delete": deleteProfile(request, response); break;
                default:       addProfile(request, response);
            }
        } catch (SQLException e) {
            showDbError(request, response, e);
        }
    }

    private void addProfile(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        ProfileBean profile = readForm(request);

        if (!isValid(profile)) {
            response.sendRedirect("index.html?error=invalid");
            return;
        }
        if (dao.exists(profile.getStudentID())) {
            response.sendRedirect("index.html?error=duplicate");
            return;
        }
        dao.insertProfile(profile);
        response.sendRedirect("ProfileServlet?action=view&msg=saved&id="
                + URLEncoder.encode(profile.getStudentID(), "UTF-8"));
    }

    private void showProfile(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        ProfileBean profile = dao.getProfileById(request.getParameter("id"));
        if (profile == null) {
            response.sendRedirect("ProfileServlet?action=list&msg=notfound");
            return;
        }
        request.setAttribute("profile", profile);
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    private void listProfiles(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        String keyword   = request.getParameter("keyword");
        String searchBy  = request.getParameter("searchBy");
        String programme = request.getParameter("programme");
        String hobby     = request.getParameter("hobby");

        List<ProfileBean> profiles = dao.findProfiles(keyword, searchBy, programme, hobby);

        request.setAttribute("profiles", profiles);
        request.setAttribute("programmes", dao.getAllProgrammes());
        request.setAttribute("totalCount", dao.countProfiles());
        request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        ProfileBean profile = dao.getProfileById(request.getParameter("id"));
        if (profile == null) {
            response.sendRedirect("ProfileServlet?action=list&msg=notfound");
            return;
        }
        request.setAttribute("profile", profile);
        request.getRequestDispatcher("editProfile.jsp").forward(request, response);
    }

    private void updateProfile(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        ProfileBean profile = readForm(request);
        String id = URLEncoder.encode(profile.getStudentID() == null ? "" : profile.getStudentID(), "UTF-8");

        if (!isValid(profile)) {
            response.sendRedirect("ProfileServlet?action=edit&msg=invalid&id=" + id);
            return;
        }
        dao.updateProfile(profile);
        response.sendRedirect("ProfileServlet?action=view&msg=updated&id=" + id);
    }

    private void deleteProfile(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        dao.deleteProfile(request.getParameter("studentID"));
        response.sendRedirect("ProfileServlet?action=list&msg=deleted");
    }

    private ProfileBean readForm(HttpServletRequest request) {
        ProfileBean p = new ProfileBean();
        p.setStudentID(trim(request.getParameter("studentID")));
        p.setName(trim(request.getParameter("name")));
        p.setProgramme(trim(request.getParameter("programme")));
        p.setEmail(trim(request.getParameter("email")));
        p.setHobbies(cleanHobbies(request.getParameter("hobbies")));
        p.setIntroduction(trim(request.getParameter("introduction")));
        return p;
    }

    private boolean isValid(ProfileBean p) {
        return notEmpty(p.getStudentID()) && p.getStudentID().length() <= 20
            && notEmpty(p.getName()) && p.getName().length() <= 100
            && notEmpty(p.getProgramme()) && p.getProgramme().length() <= 100
            && notEmpty(p.getEmail()) && p.getEmail().matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")
            && p.getEmail().length() <= 100
            && (p.getHobbies() == null || p.getHobbies().length() <= 255)
            && (p.getIntroduction() == null || p.getIntroduction().length() <= 500);
    }

    private String cleanHobbies(String raw) {
        if (raw == null) return "";
        StringBuilder sb = new StringBuilder();
        for (String h : raw.split(",")) {
            if (!h.trim().isEmpty()) {
                if (sb.length() > 0) sb.append(", ");
                sb.append(h.trim());
            }
        }
        return sb.toString();
    }

    private String trim(String s) { return s == null ? null : s.trim(); }
    private boolean notEmpty(String s) { return s != null && !s.isEmpty(); }

    private void showDbError(HttpServletRequest request, HttpServletResponse response, SQLException e)
            throws ServletException, IOException {
        log("Database error", e);
        request.setAttribute("errorMessage", e.getMessage());
        request.getRequestDispatcher("error.jsp").forward(request, response);
    }
}