<%--
<% if (!"PATIENT".equals(session.getAttribute("role"))) { response.sendRedirect("login.jsp"); return; } %>
<html>
<head><link rel="stylesheet" href="css/style.css"><title>Patient Portal</title></head>
<body>
    <div class="container">
    <div class="container">
    <h2>Describe Your Condition</h2>
    <form action="AilmentServlet" method="POST">
        <input type="hidden" name="patientId" value="<%= session.getAttribute("patientId") %>">
        <textarea name="description" placeholder="Describe your symptoms or disease here..." required style="width:100%; height:100px; padding:10px;"></textarea>
        <button type="submit">Submit to Doctor</button>
    </form>
</div>
        <h1>Welcome, <%= session.getAttribute("user") %></h1>
        <h3>Find a Donor</h3>
        <form action="SearchDonorServlet" method="GET">
            <input type="text" name="bloodGroup" placeholder="Enter Blood Group (e.g., O+)" required>
            <button type="submit">Search Donors</button>
        </form>
        <hr>
        <h3>Volunteer</h3>
        <p>Want to save lives? <a href="donorReg.jsp">Register as a Donor</a></p>
        <a href="LogoutServlet">Logout</a>
    </div>
</body>
</html>


<%
    if (!"PATIENT".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Portal | GeneLink</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>Welcome, <%= session.getAttribute("user") %></h1>
        <h3>Report Symptoms / Disease</h3>
        <form action="AilmentServlet" method="post">
            <label>Your Patient ID (Confirm):</label>
            <input type="number" name="patientId" required>
            <label>Describe your condition:</label>
            <textarea name="description" required style="width:100%; height:100px; border-radius:5px; border:1px solid #ccc;"></textarea>
            <button type="submit">Send to Doctor</button>
        </form>
        <hr>
        <a href="donorReg.jsp" class="btn">Volunteer as a Donor</a>
        <br><br>
        <a href="LogoutServlet">Logout</a>
    </div>
</body>
</html>



<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Security Check: Ensure only Patients access this
    if (!"PATIENT".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return; 
    }
    
    // Retrieve the auto-generated ID from the session
    Object pId = session.getAttribute("patientId");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Portal | GeneLink</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <style>
        .readonly-id { 
            background-color: #f4f4f4; 
            color: #7f8c8d; 
            cursor: not-allowed; 
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <span>Welcome, <b><%= session.getAttribute("user") %></b></span>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>

        <h1>Patient Medical Portal</h1>
        <p>Your Verified System ID: <b><%= pId %></b></p>

        <hr>

        <h3>Report Symptoms / Disease</h3>
        <form action="AilmentServlet" method="post">
            <label>Your Patient ID (Verified Automatically):</label>
            <input type="number" name="patientId" value="<%= pId %>" readonly class="readonly-id">
            
            <label>Describe your condition:</label>
            <textarea name="description" required 
                      placeholder="Describe your symptoms or disease here..." 
                      style="width:100%; height:100px; border-radius:5px; border:1px solid #ccc; padding:10px;"></textarea>
            
            <button type="submit">Send to Doctor</button>
        </form>

        <hr>
        
        <h3>Volunteer Services</h3>
        <p>Help others by registering for donation.</p>
        <a href="donorReg.jsp" class="btn">Volunteer as a Donor</a>
    </div>
</body>
</html>

--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.genelink.util.DBConnection" %>
<%
    // Security Check: Ensure only Patients access this
    if (!"PATIENT".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return; 
    }
    
    // Retrieve the patient ID from the session securely
    Object pIdObj = session.getAttribute("patientId");
    
    // Check if the ID exists to avoid NullPointerException
    // This replaces the broken line that had the cite error
    int myId = (pIdObj != null) ? (Integer)pIdObj : 0;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Portal | GeneLink</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>Welcome, <%= session.getAttribute("user") %></h1>
        
        <h3>Current Prescriptions</h3>
        <table border="1" style="width:100%; border-collapse: collapse;">
            <tr style="background:#3498db; color:white;">
                <th>Medication</th><th>Dosage</th><th>Status</th>
            </tr>
            <%
                try (Connection conn = DBConnection.getOracleConnection()) {
                    String sql = "SELECT * FROM Prescriptions WHERE Patient_ID = ? ORDER BY Rx_ID DESC";
                    PreparedStatement ps = conn.prepareStatement(sql);
                    ps.setInt(1, myId);
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("Medication_Name") %></td>
                <td><%= rs.getString("Dosage") %></td>
                <td><b><%= rs.getString("Status") %></b></td>
            </tr>
            <% } } catch(Exception e) { } %>
        </table>

        <hr>
        <h3>Report New Symptoms</h3>
        <form action="AilmentServlet" method="post">
            <input type="hidden" name="patientId" value="<%= myId %>">
            <textarea name="description" required style="width:100%; height:80px;"></textarea>
            <button type="submit">Submit Concern to Doctor</button>
        </form>
        <hr>

        <h3>Donor and Volunteer Services</h3>
        <p>Search for compatible donors or register to help others.</p>
        
        <form action="SearchDonorServlet" method="GET" style="margin-bottom: 15px;">
            <input type="text" name="bloodGroup" placeholder="Enter Blood Group (e.g., O+)" required style="padding:8px; border-radius:4px; border:1px solid #ccc;">
            <button type="submit" style="background:#3498db;">Search Donors</button>
        </form>

        <a href="donorReg.jsp" class="btn" style="display:inline-block; background:#2ecc71; color:white; padding:10px 20px; text-decoration:none; border-radius:5px;">Volunteer as a Donor</a>        <a href="LogoutServlet">Logout</a>
    </div>
</body>
</html>