<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- 

<%
    // Security check to ensure only Patients access this
    if (!"PATIENT".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Donor Registration</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>Donor Volunteer Form</h1>
        <p>Register to become a life-saver in the GeneLink network.</p>
        
        <form action="DonorRegistrationServlet" method="post">
            <label>Confirm Patient ID:</label>
            <input type="number" name="patientId" required placeholder="Enter your Patient ID">
            
            <label>Donation Type:</label>
            <select name="donationType" required>
                <option value="">-- Select Type --</option>
                <option value="Blood">Blood Donation</option>
                <option value="Organ">Organ Donation</option>
                <option value="Both">Both (Blood and Organ)</option>
            </select>
            
            <button type="submit">Register as Donor</button>
        </form>
        <br>
        <a href="patientDashboard.jsp" style="display:block; text-align:center;">Back to Dashboard</a>
    </div>
</body>
</html>


<%
    // Topic 1.3: Security check - Ensure only Patients access this
    if (!"PATIENT".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Retrieve the Patient ID stored in the session during login
    // If you haven't stored it as 'patientId', ensure your LoginServlet sets this attribute.
    Object patientIdObj = session.getAttribute("patientId");
    String patientId = (patientIdObj != null) ? patientIdObj.toString() : "";
%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Donor Registration</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <style>
        .readonly-id { background-color: #f4f4f4; cursor: not-allowed; color: #7f8c8d; font-weight: bold; }
        .info-note { font-size: 0.85em; color: #3498db; margin-bottom: 15px; display: block; }
    </style>
</head>
<body>
    <div class="container portal-container">
        <div class="header">
            <span>Welcome, <b><%= session.getAttribute("user") %></b></span>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>

        <h1>Donor Volunteer Form</h1>
        <p>Register to become a life-saver in the GeneLink network.</p>
        
        <form action="DonorRegistrationServlet" method="post">
            <span class="info-note">Note: Your Patient ID has been automatically verified.</span>
            
            <label>Confirmed Patient ID:</label>
            <input type="number" name="patientId" value="<%= patientId %>" readonly class="readonly-id">
            
            <label>Donation Type:</label>
            <select name="donationType" required>
                <option value="">-- Select Type --</option>
                <option value="Blood">Blood Donation</option>
                <option value="Organ">Organ Donation</option>
                <option value="Both">Both (Blood and Organ)</option>
            </select>
            
            <button type="submit" style="background:#27ae60;">Register as Donor</button>
        </form>
        <br>
        
        <div style="text-align:center;">
            <a href="patientDashboard.jsp" class="btn-small" style="text-decoration:none; color:#3498db; font-weight:bold;">
                ← Back to Patient Portal
            </a>
        </div>
    </div>
</body>
</html>

--%>

<%
    if (!"PATIENT".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    Object patientIdObj = session.getAttribute("patientId");
    String patientId = (patientIdObj != null) ? patientIdObj.toString() : "";
%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Donor Registration</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="container portal-container">
        <div class="header">
            <span>Welcome, <b><%= session.getAttribute("user") %></b></span>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>
        <h1>Donor Volunteer Form</h1>
        <form action="DonorRegistrationServlet" method="post">
            <label>Confirmed Patient ID:</label>
            <input type="number" name="patientId" value="<%= patientId %>" readonly style="background:#eee;">
            <label>Donation Type:</label>
            <select name="donationType" required>
                <option value="Blood">Blood Donation</option>
                <option value="Organ">Organ Donation</option>
                <option value="Both">Both (Blood and Organ)</option>
            </select>
            <button type="submit" style="background:#27ae60;">Register as Donor</button>
        </form>
        <div style="text-align:center; margin-top:20px;">
            <a href="patientDashboard.jsp" style="text-decoration:none; color:#3498db; font-weight:bold;">← Back to Patient Portal</a>
        </div>
    </div>
</body>
</html>