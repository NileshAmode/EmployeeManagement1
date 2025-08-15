<%@ page contentType="text/html;charset=UTF-8" language="java" import ="com.my.model.Admin"%>
<%
    // Check if user is logged in
    Admin adm =  (Admin) session.getAttribute("loggedInUser");
    boolean isLoggedIn = adm != null;
    String userEmail = isLoggedIn ? adm.getEmail() : "";
    
    String successMsg = (String) request.getAttribute("successMsg"); 
%>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Management Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)),
                        url('https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            color: white;
        }

        .navbar {
            background-color: rgba(0, 0, 0, 0.7);
            overflow: hidden;
            padding: 27px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar-left a {
            color: white;
            text-decoration: none;
            font-size: 22px;
            font-weight: 600;
            margin-right: 20px;
            transition: 0.3s;
        }

        .navbar-left a:hover {
            background-color: #575757;
            border-radius: 5px;
            padding: 10px;
        }

        .navbar-right {
            font-size: 20px;
            color: #f0f0f0;
        }

        .container {
            text-align: center;
            padding: 100px 20px;
        }

        .container h1 {
            font-size: 48px;
            margin-bottom: 20px;
        }

        .container p {
            font-size: 20px;
            max-width: 700px;
            margin: 0 auto;
            line-height: 1.6;
        }

        .buttons {
            margin-top: 40px;
        }

        .buttons a {
            text-decoration: none;
            margin: 10px;
            padding: 15px 30px;
            font-size: 18px;
            background-color: #28a745;
            color: white;
            border-radius: 8px;
            transition: 0.3s;
        }

        .buttons a:hover {
            background-color: #218838;
        }

        .disabled {
            background-color: #6c757d !important;
            pointer-events: none;
            cursor: default;
        }

        .warning {
            color: yellow;
            margin-top: 15px;
            font-size: 20px;
            font-weight: bold;
        }

        footer {
            text-align: center;
            padding: 20px;
            background-color: rgba(0,0,0,0.6);
            position: fixed;
            width: 100%;
            bottom: 0;
            color: #ccc;
        }

        .navbar-left, .navbar-right {
            display: flex;
            align-items: center;
        }

        .navbar-right span {
            margin-left: 10px;
            color: #0f0;
            font-weight: bold;
        }
    </style>
</head>
<body>

    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="navbar-left">
            <a href="home">Home</a>
            <% if (isLoggedIn) { %>
        <a href="logout">Logout</a>
    <% } else { %>
        <a href="login">Login</a>
    <% } %>
            <a href="<%= isLoggedIn ? "addEmployee" : "#" %>" class="<%= isLoggedIn ? "" : "disabled" %>">Add Employee</a>
            <a href="<%= isLoggedIn ? "employeeList" : "#" %>" class="<%= isLoggedIn ? "" : "disabled" %>">View Employee List</a>
            <a href="#about">About</a>
        </div>
        <div class="navbar-right">
            <% if (isLoggedIn) { %>
                Logged in as: <span><%= userEmail %></span>
            <% } %>
        </div>
    </div>

    <!-- Main Container -->
    <div class="container">
        <h1>Welcome to Employee Management System</h1>
        <p>This system allows you to manage employee records including login, adding employees, viewing employee list, and updating or deleting records. Streamline your HR processes with ease and efficiency.</p>

        <div class="buttons">
            <% if (isLoggedIn) { %>
        <a href="logout">Logout</a>
    <% } else { %>
        <a href="login">Login</a>
    <% } %>
            <a href="<%= isLoggedIn ? "addEmployee" : "#" %>" class="<%= isLoggedIn ? "" : "disabled" %>">Add Employee</a>
            <a href="<%= isLoggedIn ? "employeeList" : "#" %>" class="<%= isLoggedIn ? "" : "disabled" %>">Employee List</a>
        </div>

        <% if (!isLoggedIn) { %>
            <div class="warning">⚠ Please login first to add or view employees.</div>
        <% } %>
        <% if(successMsg != null) { %>
    <div style="color: lightgreen; margin-top: 32px; font-size: 20px ; font-weight: bold;">
        <%= successMsg %>
    </div>
<% } %>
    </div>

    <!-- Footer -->
    <footer>
        &copy; 2025 Employee Management System. All rights reserved.
    </footer>

</body>
</html>
