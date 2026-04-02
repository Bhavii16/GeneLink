<%-- 

<%@ page import="java.sql.*, com.genelink.util.DBConnection" %>
<%
    if (!"ADMIN".equals(session.getAttribute("role"))) { response.sendRedirect("login.jsp"); return; }
%>
<html>
<head>
    <link rel="stylesheet" href="css/style.css">
    <title>Admin Panel</title>
    <style>
        .admin-box { background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 15px 35px rgba(0,0,0,0.1); width: 80%; }
        th { background-color: #34495e; color: white; padding: 15px; }
        td { padding: 15px; border-bottom: 1px solid #eee; }
        .role-badge { background: #ecf0f1; padding: 5px 10px; border-radius: 20px; font-size: 12px; font-weight: bold; }
    </style>
</head>
<body style="background: #f4f7f6;">
    <div class="container admin-box">
        <div style="display:flex; justify-content: space-between; align-items: center;">
            <h1>Admin Control Center</h1>
            <a href="viewLogs.jsp" class="btn" style="background:#27ae60;">View MongoDB Logs</a>
        </div>
        
        <table style="width:100%; margin-top:30px;">
            <thead>
                <tr><th>User ID</th><th>Username</th><th>Role</th><th>Action</th></tr>
            </thead>
            <tbody>
                <%
                    try (Connection conn = DBConnection.getOracleConnection()) {
                        ResultSet rs = conn.createStatement().executeQuery("SELECT * FROM Users2");
                        while(rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("User_ID") %></td>
                    <td><b><%= rs.getString("Username") %></b></td>
                    <td><span class="role-badge"><%= rs.getString("Role") %></span></td>
                    <td><a href="DeleteUser?id=<%= rs.getInt("User_ID") %>" style="color:red; text-decoration:none;">Delete</a></td>
                </tr>
                <% } } catch(Exception e) { out.println(e); } %>
            </tbody>
        </table>
        <br><br>
        <a href="LogoutServlet">Sign Out</a>
    </div>
</body>
</html>

--%>

<%@ page import="java.sql.*, com.genelink.util.DBConnection" %>
<%
    if (!"ADMIN".equals(session.getAttribute("role"))) { response.sendRedirect("login.jsp"); return; }
%>
<html>
<head>
    <link rel="stylesheet" href="css/style.css">
    <title>Admin Panel</title>
</head>
<body>
    <div class="container" style="max-width:850px;">
        <div style="display:flex; justify-content:space-between; align-items:center;">
            <h1>Admin Control Center</h1>
            <a href="viewLogs.jsp" class="btn" style="background:#27ae60;">Prescription Audit</a>
        </div>
        
        <table style="width:100%; margin-top:20px; border-collapse:collapse;">
            <tr style="background:#34495e; color:white;">
                <th style="padding:15px;">ID</th><th>Username</th><th>Role</th><th>Action</th>
            </tr>
            <%
                try (Connection conn = DBConnection.getOracleConnection()) {
                    ResultSet rs = conn.createStatement().executeQuery("SELECT * FROM Users2 ORDER BY User_ID");
                    while(rs.next()) {
            %>
            <tr style="border-bottom:1px solid #ddd;">
                <td style="padding:12px;"><%= rs.getInt("User_ID") %></td>
                <td><b><%= rs.getString("Username") %></b></td>
                <td><%= rs.getString("Role") %></td>
                <td><button style="color:red; background:none; border:none; cursor:pointer;">Delete</button></td>
            </tr>
            <% } } catch(Exception e) { } %>
        </table>
        <br><a href="LogoutServlet">Logout</a>
    </div>
</body>
</html>