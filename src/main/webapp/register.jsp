<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Register</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>New User Registration</h1>
        <form action="RegisterServlet" method="post">
            <input type="text" name="uname" placeholder="Choose Username" required>
            <input type="password" name="pass" placeholder="Choose Password" required>
            <select name="role" required>
                <option value="">Select Role</option>
                <option value="DOCTOR">Doctor</option>
                <option value="PATIENT">Patient</option>
            </select>
            <button type="submit">Create Account</button>
        </form>
        <p style="text-align: center; margin-top: 10px;">
            Already have an account? <a href="login.jsp">Login here</a>
        </p>
    </div>
</body>
</html>