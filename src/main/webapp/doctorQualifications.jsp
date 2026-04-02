<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Security check: Only allow Doctors to see this page
    if (!"DOCTOR".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp?error=Access Denied");
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>GeneLink | Doctor Verification</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <style>
        .qual-box {
            background: white; 
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            max-width: 500px;
            margin: 50px auto;
        }
        .step-indicator {
            color: #3498db; 
            font-size: 0.9em;
            font-weight: bold;
            text-transform: uppercase;
            margin-bottom: 10px;
            display: block;
        }
        .info-text {
            color: #7f8c8d; 
            font-size: 0.9em;
            margin-bottom: 20px;
        }
    </style>
</head>
<body style="background: #f0f2f5;">
    <div class="qual-box">
        <span class="step-indicator">Step 1 of 2: Verification</span>
        <h1>Medical Credentials</h1>
        <p class="info-text">Please verify your professional details to proceed to Clinical Management.</p>
        
        <form action="DoctorQualificationServlet" method="POST"> 
            <label>Medical License Number (MCI/State):</label>
            <input type="text" name="licenseNo" placeholder="e.g., MCI-12345" required>
            
            <label>Primary Specialization:</label>
            <select name="specialty" required>
                <option value="">-- Select Specialty --</option>
                <option value="Genetics">Medical Genetics</option>
                <option value="Oncology">Oncology</option>
                <option value="Cardiology">Cardiology</option>
                <option value="General">General Physician</option>
                <option value="Dentist">Dentist</option>
            </select>
            
            <label>Years of Experience:</label>
            <input type="number" name="experience" min="1" max="50" required>
            
            <button type="submit" style="background: #27ae60; margin-top: 20px;">
                Verify and Enter Portal
            </button>
        </form>
        
        <div style="text-align: center; margin-top: 20px;">
            <a href="LogoutServlet" style="color: #e74c3c; text-decoration: none; font-size: 0.8em;">Cancel and Logout</a>
        </div>
    </div>
</body>
</html>