package com.genelink.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.genelink.util.DBConnection;

@WebServlet("/DoctorQualificationServlet")
public class DoctorQualificationServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 687705727963552400L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("patientId");
        String license = request.getParameter("licenseNo");
        String specialty = request.getParameter("specialty");
        int exp = Integer.parseInt(request.getParameter("experience"));

        try (Connection conn = DBConnection.getOracleConnection()) {
            String sql = "INSERT INTO Doctor_Profiles (User_ID, License_No, Specialty, Experience) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, license);
            ps.setString(3, specialty);
            ps.setInt(4, exp);
            ps.executeUpdate();
            
            response.sendRedirect("doctorDashboard.jsp");
        } catch (Exception e) {
            response.sendRedirect("doctorQualifications.jsp?error=Database Error");
        }
    }
}