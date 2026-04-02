<%-- 

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.mongodb.MongoClient, com.mongodb.client.MongoDatabase, com.mongodb.client.MongoCollection, com.mongodb.client.MongoCursor, org.bson.Document" %>
<%
    // Topic 1.3: Security check for Admin only
    if (!"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin |Activity Logs</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <style>
        .log-table { width: 90%; margin: 20px auto; border-collapse: collapse; background: #fff; }
        .log-table th, .log-table td { padding: 12px; border: 1px solid #ddd; text-align: left; }
        .log-table th { background-color: #2ecc71; color: white; }
        .status-pill { background: #e8f5e9; color: #2e7d32; padding: 4px 8px; border-radius: 4px; font-size: 0.8em; font-weight: bold; }
    </style>
</head>
<body>
    <div class="container" style="max-width: 1000px;">
        <div class="header">
            <a href="adminDashboard.jsp">← Back to Admin Control</a>
            <span>System Audit Mode</span>
        </div>
        <h1>Prescription Logs</h1>
        <p>This data is fetched directly from the NoSQL Cluster.</p>

        <table class="log-table">
            <thead>
                <tr>
                    <th>Patient ID</th>
                    <th>Medication</th>
                    <th>Dosage</th>
                    <th>Timestamp</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    // Topic 3.2: Connecting to MongoDB from JSP
                    try (MongoClient mongoClient = new MongoClient("localhost", 27017)) {
                        MongoDatabase db = mongoClient.getDatabase("GeneLinkData");
                        MongoCollection<Document> collection = db.getCollection("DNA_Logs");
                        
                        // Topic 3.3: Fetching documents (Read operation)
                        MongoCursor<Document> cursor = collection.find().iterator();
                        
                        while (cursor.hasNext()) {
                            Document doc = cursor.next();
                %>
                <tr>
                    <td><%= doc.get("patient_id") %></td>
                    <td><%= doc.get("medication") %></td>
                    <td><%= doc.get("dosage") %></td>
                    <td><%= doc.get("timestamp") %></td>
                    <td><span class="status-pill"><%= doc.get("status") %></span></td>
                </tr>
                <%
                        }
                    } catch (Exception e) {
                        out.println("<tr><td colspan='5'>Error connecting to MongoDB: " + e.getMessage() + "</td></tr>");
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>

--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.mongodb.MongoClient, com.mongodb.client.MongoDatabase, com.mongodb.client.MongoCollection, com.mongodb.client.MongoCursor, org.bson.Document" %>
<%
    if (!"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin | Activity Logs</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="container" style="max-width: 1000px;">
        <div class="header">
            <a href="adminDashboard.jsp" style="text-decoration:none; color:#3498db;">← Back to Admin Control</a>
            <span>System Audit Mode</span>
        </div>
        <h1>Prescription Logs (MongoDB)</h1>
        <table style="width:100%; border-collapse: collapse;">
            <thead>
                <tr style="background:#2ecc71; color:white;">
                    <th>Patient ID</th><th>Medication</th><th>Dosage</th><th>Timestamp</th>
                </tr>
            </thead>
            <tbody>
                <%
                    try (MongoClient mongoClient = new MongoClient("localhost", 27017)) {
                        MongoDatabase db = mongoClient.getDatabase("GeneLinkData");
                        MongoCollection<Document> collection = db.getCollection("DNA_Logs");
                        MongoCursor<Document> cursor = collection.find().iterator();
                        while (cursor.hasNext()) {
                            Document doc = cursor.next();
                %>
                <tr>
                    <td><%= doc.get("patient_id") %></td>
                    <td><%= doc.get("medication") %></td>
                    <td><%= doc.get("dosage") %></td>
                    <td><%= doc.get("timestamp") %></td>
                </tr>
                <% } } catch (Exception e) { out.println("Error loading logs"); } %>
            </tbody>
        </table>
    </div>
</body>
</html>