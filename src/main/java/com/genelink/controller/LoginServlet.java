package com.genelink.controller;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.genelink.util.DBConnection;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 7745620099072693868L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String user = request.getParameter("uname");
        String pass = request.getParameter("pass");

        try (Connection conn = DBConnection.getOracleConnection()) {
            String sql = "SELECT * FROM Users2 WHERE Username=? AND Password=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user);
            ps.setString(2, pass);
            
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int userId = rs.getInt("User_ID");
                String role = rs.getString("Role");
                String username = rs.getString("Username");

                HttpSession session = request.getSession();
                session.setAttribute("user", username);
                session.setAttribute("role", role);
                session.setAttribute("patientId", userId);

                if ("ADMIN".equals(role)) {
                    response.sendRedirect("adminDashboard.jsp");
                } else if ("DOCTOR".equals(role)) {
                    // Logic to remember doctor qualifications
                    String checkProfile = "SELECT * FROM Doctor_Profiles WHERE User_ID = ?";
                    PreparedStatement pst = conn.prepareStatement(checkProfile);
                    pst.setInt(1, userId);
                    ResultSet rsProfile = pst.executeQuery();

                    if (rsProfile.next()) {
                        response.sendRedirect("doctorDashboard.jsp");
                    } else {
                        response.sendRedirect("doctorQualifications.jsp");
                    }
                } else {
                    response.sendRedirect("patientDashboard.jsp");
                }
            } else {
                response.sendRedirect("login.jsp?error=Invalid Credentials");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}