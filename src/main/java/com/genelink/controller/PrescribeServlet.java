//
//
//
//package com.genelink.controller;
//
//import java.io.IOException;
//import java.io.PrintWriter;
//import java.sql.Connection;
//import java.sql.PreparedStatement;
//import java.sql.SQLException;
//
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//
//// MongoDB Imports (Topic 3.2)
//import com.mongodb.MongoClient;
//import com.mongodb.client.MongoCollection;
//import com.mongodb.client.MongoDatabase;
//import org.bson.Document;
//
//import com.genelink.util.DBConnection;
//
//@WebServlet("/PrescribeServlet")
//public class PrescribeServlet extends HttpServlet {
//    private static final long serialVersionUID = 8465429392423242417L;
//
//    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
//            throws ServletException, IOException {
//        
//        String pid = request.getParameter("patientId");
//        String med = request.getParameter("medication");
//        String dose = request.getParameter("dosage");
//        
//        response.setContentType("text/html");
//        PrintWriter out = response.getWriter();
//
//        // 1. ORACLE SQL PORTION (Topic 3.1)
//        try (Connection conn = DBConnection.getOracleConnection()) {
//            String sql = "INSERT INTO Prescriptions (Rx_ID, Patient_ID, Medication_Name, Dosage) VALUES (SEQ_RX.NEXTVAL, ?, ?, ?)";
//            PreparedStatement ps = conn.prepareStatement(sql);
//            ps.setInt(1, Integer.parseInt(pid));
//            ps.setString(2, med);
//            ps.setString(3, dose);
//            
//            ps.executeUpdate();
//            out.println("<h2 style='color:green;'>Success: Prescription saved in Oracle!</h2>");
//
//            // 2. MONGODB PORTION (Topic 3.2 & 3.3)
//            // We use MongoDB to store a "log" of the prescription as an unstructured document
//            try (MongoClient mongoClient = new MongoClient("localhost", 27017)) {
//                MongoDatabase db = mongoClient.getDatabase("GeneLinkData");
//                MongoCollection<Document> collection = db.getCollection("DNA_Logs");
//
//                Document logEntry = new Document("patient_id", pid)
//                        .append("medication", med)
//                        .append("dosage", dose)
//                        .append("timestamp", new java.util.Date())
//                        .append("status", "VERIFIED");
//
//                collection.insertOne(logEntry);
//                out.println("<p style='color:blue;'>NoSQL: Prescription also logged in MongoDB.</p>");
//            } catch (Exception mongoEx) {
//                out.println("<p style='color:orange;'>Warning: MongoDB Logging failed, but Oracle record is safe.</p>");
//            }
//
//        } catch (SQLException e) {
//            // Topic 2.2: This catches your PL/SQL Trigger (Genetic Conflict Error)
//            out.println("<div style='border:2px solid red; padding:10px;'>");
//            out.println("<h2 style='color:red;'>CRITICAL GENETIC CONFLICT:</h2>");
//            out.println("<p>" + e.getMessage() + "</p>");
//            out.println("</div>");
//        } catch (Exception e) {
//            out.println("General System Error: " + e.getMessage());
//        }
//        
//        out.println("<br><br><a href='index.jsp'>Return to Portal</a>");
//        out.println(" | <a href='dashboard.jsp'>View Dashboard</a>");
//    }
//}

package com.genelink.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.genelink.util.DBConnection;

@WebServlet("/PrescribeServlet")
public class PrescribeServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 8465429392423242417L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pid = request.getParameter("patientId");
        String med = request.getParameter("medication");
        String dose = request.getParameter("dosage");

        try (Connection conn = DBConnection.getOracleConnection()) {
            // 1. Save the Prescription
            String sqlRx = "INSERT INTO Prescriptions (Rx_ID, Patient_ID, Medication_Name, Dosage) VALUES (SEQ_RX.NEXTVAL, ?, ?, ?)";
            PreparedStatement ps1 = conn.prepareStatement(sqlRx);
            ps1.setInt(1, Integer.parseInt(pid));
            ps1.setString(2, med);
            ps1.setString(3, dose);
            ps1.executeUpdate();

            // 2. Mark ailment as COMPLETED so it leaves the doctor's pending list
            String sqlAilment = "UPDATE Patient_Ailments SET Status = 'COMPLETED' WHERE Patient_ID = ? AND Status = 'PENDING'";
            PreparedStatement ps2 = conn.prepareStatement(sqlAilment);
            ps2.setInt(1, Integer.parseInt(pid));
            ps2.executeUpdate();

            response.sendRedirect("doctorDashboard.jsp?msg=Prescription Successfully Saved");
        } catch (Exception e) {
            response.sendRedirect("doctorDashboard.jsp?error=" + e.getMessage());
        }
    }
}