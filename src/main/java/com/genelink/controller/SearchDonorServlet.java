package com.genelink.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.genelink.util.DBConnection;

@WebServlet("/SearchDonorServlet")
public class SearchDonorServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String bloodGroup = request.getParameter("bloodGroup");
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try (Connection conn = DBConnection.getOracleConnection()) {
            // Topic 3.1: Searching for matching donors in the Patients table
            String sql = "SELECT FullName, BloodType FROM Patients WHERE Is_Donor = 'YES' AND BloodType = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, bloodGroup);
            ResultSet rs = ps.executeQuery();

            out.println("<html><head><link rel='stylesheet' href='css/style.css'></head><body>");
            out.println("<div class='container' style='max-width:600px;'>");
            out.println("<h2>Available Donors for " + bloodGroup + "</h2>");
            out.println("<ul>");

            boolean found = false;
            while (rs.next()) {
                found = true;
                out.println("<li><b>" + rs.getString("FullName") + "</b> - Match Type: " + rs.getString("BloodType") + "</li>");
            }

            if (!found) {
                out.println("<p>No matching donors found at this time.</p>");
            }

            out.println("</ul><br><a href='patientDashboard.jsp'>Back to Dashboard</a></div></body></html>");
            
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
}