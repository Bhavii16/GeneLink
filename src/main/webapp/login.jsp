<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>GeneLink | Login</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>GeneLink Login</h1>
        <form action="LoginServlet" method="post">
            <input type="text" name="uname" placeholder="Username" required>
            <input type="password" name="pass" placeholder="Password" required>
            <button type="submit">Login</button>
            <p style="text-align: center; margin-top: 15px;">
    New user? <a href="register.jsp" style="color: #3498db; text-decoration: none; font-weight: bold;">Register Here</a>
</p>
        </form>
        <p style="color:red;">${param.error}</p>
    </div>
</body>
</html>