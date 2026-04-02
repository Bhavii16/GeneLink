package com.genelink.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.genelink.util.DBConnection;

@WebServlet("/AilmentServlet")
public class AilmentServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 7809949608701472153L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pid = request.getParameter("patientId");
        String desc = request.getParameter("description");

        try (Connection conn = DBConnection.getOracleConnection()) {
            String sql = "INSERT INTO Patient_Ailments (Ailment_ID, Patient_ID, Condition_Description) VALUES (SEQ_AILMENT.NEXTVAL, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(pid));
            ps.setString(2, desc);
            ps.executeUpdate();
            
            response.sendRedirect("patientDashboard.jsp?msg=Report sent to Doctor");
        } catch (Exception e) {
            response.sendRedirect("patientDashboard.jsp?error=" + e.getMessage());
        }
    }
}