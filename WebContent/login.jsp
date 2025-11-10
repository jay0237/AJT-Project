<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Healthcare Management System</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <div class="container">
        <div class="login-container">
            <h2>Login</h2>
            
            <% String error = request.getParameter("error"); %>
            <% String success = request.getParameter("success"); %>
            
            <% if (error != null) { %>
                <div class="alert alert-error"><%= error %></div>
            <% } %>
            
            <% if (success != null) { %>
                <div class="alert alert-success"><%= success %></div>
            <% } %>
            
            <form action="LoginServlet" method="post" class="login-form">
                <div class="form-group">
                    <label for="userType">Login As:</label>
                    <select name="userType" id="userType" required>
                        <option value="patient">Patient</option>
                        <option value="doctor">Doctor</option>
                        <option value="admin">Administrator</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" required>
                </div>
                
                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" id="password" name="password" required>
                </div>
                
                <button type="submit" class="btn btn-primary">Login</button>
            </form>
            
            <p class="register-link">Don't have an account? <a href="register.jsp">Register here</a></p>
            <p class="home-link"><a href="index.jsp">Back to Home</a></p>
        </div>
    </div>
</body>
</html>

