<%-- 

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.genelink.util.DBConnection" %>




<%
    // Security Check: Topic 1.3
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Medical Dashboard</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <style>
        .table-container { max-width: 800px; margin: 20px auto; background: white; padding: 20px; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { text-align: left; padding: 12px; border-bottom: 1px solid #ddd; }
        th { background-color: #3498db; color: white; }
        tr:hover { background-color: #f1f1f1; }
    </style>
</head>
<body>
    <div class="table-container">
        <div class="header">
            <a href="index.jsp" style="text-decoration:none; color:#3498db;">← Back to Portal</a>
            <span>Logged in as: <b><%= session.getAttribute("user") %></b></span>
        </div>
        
        <h1>Prescription History</h1>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Patient ID</th>
                    <th>Medication</th>
                    <th>Dosage</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    // Topic 3.1: JDBC Execution in JSP (for quick display)
                    try (Connection conn = DBConnection.getOracleConnection()) {
                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT * FROM Prescriptions ORDER BY Rx_ID DESC");
                        
                        while(rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("Rx_ID") %></td>
                    <td><%= rs.getInt("Patient_ID") %></td>
                    <td><%= rs.getString("Medication_Name") %></td>
                    <td><%= rs.getString("Dosage") %></td>
                    <td><span style="color:green;">●</span> <%= rs.getString("Status") %></td>
                </tr>
                <%
                        }
                    } catch(Exception e) {
                        out.println("<tr><td colspan='5'>Error loading data: " + e.getMessage() + "</td></tr>");
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>

--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.genelink.util.DBConnection" %>
<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    // Dynamic Back Link Logic
    String portalLink = "login.jsp";
    String role = (String) session.getAttribute("role");
    if ("ADMIN".equals(role)) portalLink = "adminDashboard.jsp";
    else if ("DOCTOR".equals(role)) portalLink = "doctorDashboard.jsp";
    else if ("PATIENT".equals(role)) portalLink = "patientDashboard.jsp";
%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Medical Dashboard</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <style>
        .table-container { max-width: 800px; margin: 20px auto; background: white; padding: 20px; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { text-align: left; padding: 12px; border-bottom: 1px solid #ddd; }
        th { background-color: #3498db; color: white; }
    </style>
</head>
<body>
    <div class="table-container">
        <div class="header">
            <a href="<%= portalLink %>" style="text-decoration:none; color:#3498db;">← Back to Portal</a>
            <span>Logged in as: <b><%= session.getAttribute("user") %></b></span>
        </div>
        <h1>Prescription History</h1>
        <table>
            <thead>
                <tr><th>ID</th><th>Patient ID</th><th>Medication</th><th>Dosage</th><th>Status</th></tr>
            </thead>
            <tbody>
                <%
                    try (Connection conn = DBConnection.getOracleConnection()) {
                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT * FROM Prescriptions ORDER BY Rx_ID DESC");
                        while(rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("Rx_ID") %></td>
                    <td><%= rs.getInt("Patient_ID") %></td>
                    <td><%= rs.getString("Medication_Name") %></td>
                    <td><%= rs.getString("Dosage") %></td>
                    <td><span style="color:green;">●</span> <%= rs.getString("Status") %></td>
                </tr>
                <% } } catch(Exception e) { out.println("<tr><td colspan='5'>Error loading data</td></tr>"); } %>
            </tbody>
        </table>
    </div>
</body>
</html>

