<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.*" %>

<html>
<head>
    <title>Login Page</title>

    <!-- Font Awesome for Home Icon -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

   <style>
    body {
        background: url('https://images.unsplash.com/photo-1496307042754-b4aa456c4a2d?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
        background-size: cover;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    .top-bar {
        width: 100%;
        display: flex;
        justify-content: flex-end;
        padding: 15px 25px;
        background-color: rgba(0, 0, 0, 0.3);
    }

    .home-link {
        color: #fff;
        background-color: #007bff;
        padding: 10px 18px;
        border-radius: 25px;
        text-decoration: none;
        font-size: 16px;
        display: flex;
        align-items: center;
        box-shadow: 0 3px 8px rgba(0, 123, 255, 0.4);
        transition: background-color 0.3s ease, transform 0.2s ease;
    }

    .home-link:hover {
        background-color: #0056b3;
        transform: scale(1.05);
    }

    .home-link i {
        margin-right: 8px;
    }

    .login-box {
        background: rgba(255, 255, 255, 0.97);
        padding: 40px 45px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        width: 370px;
        margin-top: 40px;
        transition: all 0.3s ease;
    }

    .login-box:hover {
        transform: translateY(-2px);
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #00796b;
        font-size: 26px;
        letter-spacing: 1px;
    }

    label {
        font-weight: bold;
        margin-top: 12px;
        display: block;
        color: #444;
        font-size: 14px;
    }

    input[type="email"],
    input[type="password"] {
        width: 100%;
        padding: 12px;
        margin-top: 6px;
        border-radius: 8px;
        border: 1px solid #ccc;
        background: #f5f5f5;
        font-size: 14px;
        transition: border-color 0.3s ease;
    }

    input[type="email"]:focus,
    input[type="password"]:focus {
        border-color: #00796b;
        outline: none;
        background-color: #fff;
    }

    .error-field {
        border-color: red;
    }

    .error-text {
        font-size: 13px;
        color: red;
        margin-top: 4px;
    }

    button {
        background-color: #00796b;
        color: white;
        width: 100%;
        padding: 13px;
        border: none;
        border-radius: 8px;
        margin-top: 25px;
        cursor: pointer;
        font-size: 16px;
        transition: background-color 0.3s ease, transform 0.2s ease;
    }

    button:hover {
        background-color: #004d40;
        transform: scale(1.03);
    }

    .register-link {
        margin-top: 20px;
        text-align: center;
        font-size: 14px;
    }

    .register-link a {
        color: #00796b;
        text-decoration: none;
        font-weight: bold;
    }

    .register-link a:hover {
        text-decoration: underline;
    }

    .msg {
        background-color: #dff0d8;
        color: #3c763d;
        padding: 10px;
        border: 1px solid #d6e9c6;
        border-radius: 6px;
        font-size: 14px;
        margin-bottom: 15px;
        text-align: center;
    }

    @media (max-width: 480px) {
        .login-box {
            width: 90%;
            padding: 30px 20px;
        }

        .home-link {
            padding: 8px 12px;
            font-size: 14px;
        }
    }
</style>

</head>
<body>

<!-- Home Icon -->
<div class="top-bar">
    <a href="home" class="home-link">
        <i class="fas fa-home"></i> Home
    </a>
</div>

<!-- Login Box -->
<div class="login-box">
    <h2>Login</h2>

    <c:if test="${not empty msg}">
    <div class="msg">${msg}</div>
    </c:if>
    
    

    <form action="admlogin" method="post" onsubmit="return validateLoginForm();">
        <label for="email">Email:</label>
        <input type="email" id="email" name="email">
        <div id="emailError" class="error-text"></div>

        <label for="password">Password:</label>
        <input type="password" id="password" name="password">
        <div id="passwordError" class="error-text"></div>

        <button type="submit">Login</button>
    </form>

    <div class="register-link">
        Don’t have an account? <a href="register">Register here</a>
    </div>
</div>

<!-- JS Validation -->
<script>
    function validateLoginForm() {
        let valid = true;

        document.getElementById("emailError").innerText = "";
        document.getElementById("passwordError").innerText = "";
        document.getElementById("email").classList.remove("error-field");
        document.getElementById("password").classList.remove("error-field");

        let email = document.getElementById("email").value.trim();
        let password = document.getElementById("password").value.trim();

        if (email === "") {
            document.getElementById("emailError").innerText = "Email is required.";
            document.getElementById("email").classList.add("error-field");
            valid = false;
        } else if (!email.includes("@")) {
            document.getElementById("emailError").innerText = "Invalid email format.";
            document.getElementById("email").classList.add("error-field");
            valid = false;
        }

        if (password === "") {
            document.getElementById("passwordError").innerText = "Password is required.";
            document.getElementById("password").classList.add("error-field");
            valid = false;
        }

        return valid;
    }
</script>

</body>
</html>
