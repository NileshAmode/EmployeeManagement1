<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Registration</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: url('https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
            background-size: cover;
            height: 100vh;
        }

        .top-bar {
            width: 100%;
            display: flex;
            justify-content: flex-end;
            padding: 15px 30px;
        }

        .top-bar a {
            background-color: #004d40;
            color: white;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }

        .top-bar a:hover {
            background-color: #00332c;
        }

        .form-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            height: calc(100vh - 60px); /* Adjusted for top bar */
        }

        .form-container {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 30px 35px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.25);
            width: 500px;
        }

        .form-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            font-weight: 600;
            display: block;
            margin-bottom: 5px;
            color: #333;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #bbb;
            border-radius: 6px;
            font-size: 14px;
            background: #fafafa;
        }

        textarea {
            resize: vertical;
        }

        .gender-options {
            display: flex;
            gap: 10px;
            margin-top: 5px;
        }

        .gender-options label {
            font-weight: normal;
        }

        .error-msg {
            color: red;
            font-size: 13px;
            margin-top: 3px;
        }

        button {
            width: 100%;
            padding: 12px;
            background-color: #00796b;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #005a4f;
        }

        .login-link {
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
        }

        .login-link a {
            color: #00796b;
            text-decoration: none;
        }

        .login-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="top-bar">
    <a href="home">Home</a>
</div>

<div class="form-wrapper">
    <div class="form-container">
        <h2>Admin Registration</h2>

        <form id="registrationForm" action="adminRegister" method="post" onsubmit="return validateForm();">
            <div class="form-group">
                <label for="fname">First Name:</label>
                <input type="text" name="fname" id="fname">
                <div class="error-msg" id="fnameError"></div>
            </div>

            <div class="form-group">
                <label for="lname">Last Name:</label>
                <input type="text" name="lname" id="lname">
                <div class="error-msg" id="lnameError"></div>
            </div>

            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" name="email" id="email">
                <div class="error-msg" id="emailError"></div>
            </div>

            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" name="password" id="password">
                <div class="error-msg" id="passwordError"></div>
            </div>

            <div class="form-group">
                <label for="aadhar">Aadhar Number:</label>
                <input type="text" name="aadhar" id="aadhar" maxlength="12">
                <div class="error-msg" id="aadharError"></div>
            </div>

            <div class="form-group">
                <label for="address">Address:</label>
                <textarea name="address" id="address" rows="3"></textarea>
                <div class="error-msg" id="addressError"></div>
            </div>

            <div class="form-group">
                <label>Gender:</label>
                <div class="gender-options">
                    <label><input type="radio" name="gender" value="Male"> Male</label>
                    <label><input type="radio" name="gender" value="Female"> Female</label>
                    <label><input type="radio" name="gender" value="Other"> Other</label>
                </div>
                <div class="error-msg" id="genderError"></div>
            </div>

            <button type="submit">Register</button>
        </form>

        <div class="login-link">
            Already registered? <a href="login">Login here</a>
        </div>
    </div>
</div>

<script>
    function validateForm() {
        let isValid = true;

        const fname = document.getElementById('fname').value.trim();
        const lname = document.getElementById('lname').value.trim();
        const email = document.getElementById('email').value.trim();
        const password = document.getElementById('password').value.trim();
        const aadhar = document.getElementById('aadhar').value.trim();
        const address = document.getElementById('address').value.trim();
        const gender = document.querySelector('input[name="gender"]:checked');

        document.querySelectorAll('.error-msg').forEach(el => el.innerText = '');

        if (fname === '') {
            document.getElementById('fnameError').innerText = 'First name is required.';
            isValid = false;
        }

        if (lname === '') {
            document.getElementById('lnameError').innerText = 'Last name is required.';
            isValid = false;
        }

        if (email === '') {
            document.getElementById('emailError').innerText = 'Email is required.';
            isValid = false;
        } else if (!/^\S+@\S+\.\S+$/.test(email)) {
            document.getElementById('emailError').innerText = 'Invalid email format.';
            isValid = false;
        }

        if (password.length < 6) {
            document.getElementById('passwordError').innerText = 'Password must be at least 6 characters.';
            isValid = false;
        }

        if (!/^\d{12}$/.test(aadhar)) {
            document.getElementById('aadharError').innerText = 'Aadhar must be exactly 12 digits.';
            isValid = false;
        }

        if (address === '') {
            document.getElementById('addressError').innerText = 'Address is required.';
            isValid = false;
        }

        if (!gender) {
            document.getElementById('genderError').innerText = 'Please select a gender.';
            isValid = false;
        }

        return isValid;
    }
</script>

</body>
</html>
