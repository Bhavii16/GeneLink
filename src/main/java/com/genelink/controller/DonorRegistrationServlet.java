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

@WebServlet("/DonorRegistrationServlet")
public class DonorRegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String pid = request.getParameter("patientId");
        String type = request.getParameter("donationType");

        try (Connection conn = DBConnection.getOracleConnection()) {
            // 1. Insert into Donor_Registry
            String sql = "INSERT INTO Donor_Registry (Donor_ID, Patient_ID, Donation_Type) VALUES (SEQ_DONOR.NEXTVAL, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(pid));
            ps.setString(2, type);
            
            // 2. Update Patient table to set Is_Donor to 'YES'
            String updateSql = "UPDATE Patients SET Is_Donor = 'YES' WHERE Patient_ID = ?";
            PreparedStatement psUpdate = conn.prepareStatement(updateSql);
            psUpdate.setInt(1, Integer.parseInt(pid));
            
            ps.executeUpdate();
            psUpdate.executeUpdate();
            
            response.sendRedirect("patientDashboard.jsp?msg=Successfully registered as a donor!");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("donorReg.jsp?error=Registration failed. Ensure Patient ID is correct.");
        }
    }
}