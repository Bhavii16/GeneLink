
<%-- 
<%
    // Topic 1.3: Session Tracking - Security Check
    // If no session exists, redirect to login page
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp?error=Please login first");
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>GeneLink | DNA Medical Portal</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="container portal-container">
        <div class="header">
            <span>Welcome, <b><%= session.getAttribute("user") %></b></span>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>
        
        <h1>GeneLink Medical System</h1>
        <p>Enter prescription details to check genetic compatibility.</p>
        
        <form action="PrescribeServlet" method="post">
            <label>Patient ID:</label>
            <input type="number" name="patientId" required>
            
            <label>Medication Name:</label>
            <input type="text" name="medication" placeholder="e.g., Medication-X" required>
            
            <label>Dosage:</label>
            <input type="text" name="dosage" required>
            
            <button type="submit">Verify and Save Prescription</button>
        </form>
        <p style="margin-top:20px;">
    <a href="dashboard.jsp" style="color:#3498db; font-weight:bold;">View All Prescriptions →</a>
</p>
    </div>
</body>
</html>


<%@ page import="java.sql.*, com.genelink.util.DBConnection" %>
<%
    if (!"DOCTOR".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp?error=Access Denied");
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Doctor Portal</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <style>
        .ailment-card { background: #f9f9f9; border-left: 5px solid #3498db; padding: 15px; margin-bottom: 10px; border-radius: 4px; }
        .crud-actions { margin-top: 10px; }
        .btn-small { padding: 5px 10px; font-size: 12px; text-decoration: none; border-radius: 3px; }
    </style>
</head>
<body>
    <div class="container portal-container" style="max-width: 900px;">
        <div class="header">
            <span>Dr. <b><%= session.getAttribute("user") %></b></span>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>
        
        <h1>Clinical Management</h1>
        
        <h3>Pending Patient Ailments (Read)</h3>
        <div class="ailment-list">
            <%
                try (Connection conn = DBConnection.getOracleConnection()) {
                    String sql = "SELECT a.*, p.FullName FROM Patient_Ailments a JOIN Patients p ON a.Patient_ID = p.Patient_ID WHERE a.Status = 'PENDING'";
                    ResultSet rs = conn.createStatement().executeQuery(sql);
                    while(rs.next()) {
            %>
                <div class="ailment-card">
                    <strong>Patient: <%= rs.getString("FullName") %> (ID: <%= rs.getInt("Patient_ID") %>)</strong>
                    <p><%= rs.getString("Condition_Description") %></p>
                    <div class="crud-actions">
                        <button onclick="document.getElementById('pId').value='<%= rs.getInt("Patient_ID") %>'">Select to Prescribe</button>
                        <a href="AilmentActionServlet?action=delete&id=<%= rs.getInt("Ailment_ID") %>" class="btn-small" style="background:#e74c3c; color:white;">Dismiss</a>
                    </div>
                </div>
            <% } } catch(Exception e) { out.println("No pending cases."); } %>
        </div>

        <hr>

        <h3>New Prescription (Create/Update)</h3>
        <form action="PrescribeServlet" method="post">
            <label>Target Patient ID:</label>
            <input type="number" name="patientId" id="pId" required readonly>
            
            <label>Medication Name:</label>
            <input type="text" name="medication" required>
            
            <label>Dosage:</label>
            <input type="text" name="dosage" required>
            
            <button type="submit">Verify & Save Prescription</button>
        </form>
        
        <p style="margin-top:20px;">
            <a href="dashboard.jsp" style="color:#3498db; font-weight:bold;">View All Prescription History →</a>
        </p>
    </div>
</body>
</html>


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.genelink.util.DBConnection" %>
<%
    // Topic 1.3: Security Check - Ensure only Doctors can access
    if (!"DOCTOR".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp?error=Access Denied");
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Clinical Management</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <style>
        .ailment-display-box { 
            background: #eef7ff; 
            border: 1px solid #3498db; 
            padding: 20px; 
            margin: 20px 0; 
            border-radius: 8px; 
        }
        .ailment-display-box h4 { margin-top: 0; color: #2c3e50; }
        #ailmentText { font-style: italic; color: #34495e; }
        select { width: 100%; padding: 10px; margin-bottom: 20px; border-radius: 5px; border: 1px solid #ccc; }
    </style>
</head>
<body>
    <div class="container portal-container" style="max-width: 900px;">
        <div class="header">
            <span>Logged in as: Dr. <b><%= session.getAttribute("user") %></b></span>
            <a href="doctorDashboard.jsp" class="logout-btn" style="margin-right:10px; background:#3498db;">Portal Home</a>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>
        
        <h1>Clinical Management</h1>
        <p>Select a patient from the pending list to view details and prescribe medication.</p>

        <label><b>Select Target Patient ID:</b></label>
        <select name="patientIdSelector" id="pIdSelector" onchange="updateAilmentInfo()">
            <option value="">-- Choose a Pending Ailment --</option>
            <%
                try (Connection conn = DBConnection.getOracleConnection()) {
                    // Topic 3.1: Fetching pending ailments via JDBC
                    String sql = "SELECT a.*, p.FullName FROM Patient_Ailments a JOIN Patients p ON a.Patient_ID = p.Patient_ID WHERE a.Status = 'PENDING'";
                    ResultSet rs = conn.createStatement().executeQuery(sql);
                    while(rs.next()) {
            %>
                <option value="<%= rs.getInt("Patient_ID") %>" data-desc="<%= rs.getString("Condition_Description") %>">
                    ID: <%= rs.getInt("Patient_ID") %> - <%= rs.getString("FullName") %>
                </option>
            <% 
                    } 
                } catch(Exception e) { out.println("<option disabled>Error loading ailments</option>"); } 
            %>
        </select>

        <div class="ailment-display-box">
            <h4>Reported Condition:</h4>
            <p id="ailmentText">Please select a patient ID from the dropdown above to view their symptoms.</p>
        </div>

        <hr>

        <h3>New Prescription (Create/Update)</h3>
        <form action="PrescribeServlet" method="post">
            <label>Confirmed Patient ID:</label>
            <input type="number" name="patientId" id="targetPId" required readonly style="background:#eee;">
            
            <label>Medication Name:</label>
            <input type="text" name="medication" placeholder="Enter medication" required>
            
            <label>Dosage Instructions:</label>
            <input type="text" name="dosage" placeholder="e.g., 500mg Twice Daily" required>
            
            <button type="submit" style="background:#27ae60;">Verify and Save Prescription</button>
        </form>
        
        <p style="margin-top:20px; text-align:center;">
            <a href="dashboard.jsp" style="color:#3498db; font-weight:bold;">View All Prescription History →</a>
        </p>
    </div>

    <script>
    function updateAilmentInfo() {
        var selector = document.getElementById("pIdSelector");
        var selectedOption = selector.options[selector.selectedIndex];
        
        // Extract data from the selected option
        var pId = selectedOption.value;
        var description = selectedOption.getAttribute("data-desc");

        // Update the form and display box automatically
        if(pId) {
            document.getElementById("targetPId").value = pId;
            document.getElementById("ailmentText").innerText = "\"" + description + "\"";
        } else {
            document.getElementById("targetPId").value = "";
            document.getElementById("ailmentText").innerText = "Please select a patient ID from the dropdown above to view their symptoms.";
        }
    }
    </script>
</body>
</html>



<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.genelink.util.DBConnection" %>
<%
    if (!"DOCTOR".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp?error=Access Denied");
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Clinical Management</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <style>
        .ailment-display-box { background: #eef7ff; border: 1px solid #3498db; padding: 20px; margin: 20px 0; border-radius: 8px; }
        .header { display: flex; justify-content: space-between; align-items: center; }
        .logout-btn { background: #e74c3c; color: white; padding: 8px 15px; border-radius: 5px; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container portal-container" style="max-width: 900px;">
        <div class="header">
            <span>Dr. <b><%= session.getAttribute("user") %></b></span>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>
        
        <h1>Clinical Management</h1>

        <label><b>Select Target Patient ID:</b></label>
        <select id="pIdSelector" onchange="updateAilmentInfo()">
            <option value="">-- Choose a Ailment --</option>
            <%
                try (Connection conn = DBConnection.getOracleConnection()) {
                    // Join with Users2 to show the patient's name correctly
                    String sql = "SELECT a.*, u.Username FROM Patient_Ailments a JOIN Users2 u ON a.Patient_ID = u.User_ID WHERE a.Status = 'PENDING'";
                    ResultSet rs = conn.createStatement().executeQuery(sql);
                    while(rs.next()) {
            %>
                <option value="<%= rs.getInt("Patient_ID") %>" data-desc="<%= rs.getString("Condition_Description") %>">
                    ID: <%= rs.getInt("Patient_ID") %> - <%= rs.getString("Username") %>
                </option>
            <% 
                    } 
                } catch(Exception e) { out.println("<option disabled>Error loading ailments</option>"); } 
            %>
        </select>

        <div class="ailment-display-box">
            <h4>Reported Condition:</h4>
            <p id="ailmentText">Select a patient ID from the dropdown to view details.</p>
        </div>

        <form action="PrescribeServlet" method="post">
            <input type="hidden" name="patientId" id="targetPId">
            <label>Medication:</label> <input type="text" name="medication" required>
            <label>Dosage:</label> <input type="text" name="dosage" required>
            <button type="submit" style="background:#27ae60;">Save Prescription</button>
        </form>
    </div>

    <script>
    function updateAilmentInfo() {
        var sel = document.getElementById("pIdSelector");
        var opt = sel.options[sel.selectedIndex];
        document.getElementById("targetPId").value = opt.value;
        document.getElementById("ailmentText").innerText = opt.getAttribute("data-desc") || "Select a patient.";
    }
    </script>
</body>
</html>

--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.genelink.util.DBConnection" %>
<%
    if (!"DOCTOR".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp?error=Access Denied");
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Clinical Management</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <style>
        .ailment-box { background: #eef7ff; border: 1px solid #3498db; padding: 20px; border-radius: 8px; margin: 20px 0; }
        .header { display: flex; justify-content: space-between; align-items: center; }
        .logout-btn { background: #e74c3c; color: white; padding: 8px 15px; border-radius: 5px; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container portal-container" style="max-width: 900px;">
        <div class="header">
            <span>Logged in as: Dr. <b><%= session.getAttribute("user") %></b></span>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>
        
        <h1>Clinical Management</h1>
        <p>Select a pending ailment to view details and prescribe medication.</p>

        <label><b>Pending Patient Concerns:</b></label>
        <select id="pIdSelector" onchange="updateAilmentInfo()" style="width:100%; padding:10px; margin-bottom:20px;">
            <option value="">-- Select a Patient Concern --</option>
            <%
                try (Connection conn = DBConnection.getOracleConnection()) {
                    // Join with Users2 to show the patient's name [cite: 116]
                    String sql = "SELECT a.*, u.Username FROM Patient_Ailments a JOIN Users2 u ON a.Patient_ID = u.User_ID WHERE a.Status = 'PENDING'";
                    ResultSet rs = conn.createStatement().executeQuery(sql);
                    while(rs.next()) {
            %>
                <option value="<%= rs.getInt("Patient_ID") %>" data-desc="<%= rs.getString("Condition_Description") %>">
                    ID: <%= rs.getInt("Patient_ID") %> - <%= rs.getString("Username") %>
                </option>
            <% } } catch(Exception e) { out.println("<option disabled>Error loading concerns</option>"); } %>
        </select>

        <div class="ailment-box">
            <h4>Reported Condition:</h4>
            <p id="ailmentText" style="font-style:italic;">Please select a patient ID above.</p>
        </div>

        <form action="PrescribeServlet" method="post">
            <input type="hidden" name="patientId" id="targetPId">
            <label>Medication Name:</label>
            <input type="text" name="medication" placeholder="Enter medication" required>
            <label>Dosage Instructions:</label>
            <input type="text" name="dosage" placeholder="e.g., 500mg Twice Daily" required>
            <button type="submit" style="background:#27ae60; margin-top:10px;">Save and Send Prescription</button>
        </form>
    </div>

    <script>
    function updateAilmentInfo() {
        var sel = document.getElementById("pIdSelector");
        var opt = sel.options[sel.selectedIndex];
        document.getElementById("targetPId").value = opt.value;
        document.getElementById("ailmentText").innerText = opt.getAttribute("data-desc") || "Select a patient.";
    }
    </script>
</body>
</html>