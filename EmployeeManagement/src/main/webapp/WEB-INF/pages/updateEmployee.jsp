<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Employee</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            background: url('https://images.unsplash.com/photo-1521737604893-d14cc237f11d?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
            background-size: cover;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            min-height: 100vh;
        }

        .top-bar {
            width: 100%;
            background-color: rgba(0, 0, 0, 0.4);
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

        .form-box {
            background: rgba(255, 255, 255, 0.95);
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
            width: 90%;
            max-width: 500px;
            margin-top: 30px;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input[type="text"],
        input[type="email"],
        input[type="number"],
        input[type="date"],
        select,
        textarea {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 6px;
            border: 1px solid #ccc;
            background: #f9f9f9;
        }

        textarea {
            resize: vertical;
        }

        .gender-options {
            display: flex;
            align-items: center;
            margin-top: 5px;
        }

        .gender-options label {
            margin-right: 20px;
            font-weight: normal;
        }

        .error {
            color: red;
            font-size: 13px;
            margin-top: 3px;
        }

        button {
            background-color: #00796b;
            color: white;
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 6px;
            margin-top: 25px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background-color: #004d40;
        }

        @media (max-width: 600px) {
            .form-box {
                padding: 20px;
            }

            .top-bar {
                justify-content: center;
            }
        }
    </style>
</head>
<body>

<div class="top-bar">
    <a href="home">Home</a>
</div>

<div class="form-box">
    <h2>Update Employee</h2>
    <form name="employeeForm" action="${pageContext.request.contextPath}/update" method="post" onsubmit="return validateForm();">

        <!-- Hidden field for ID -->
        <input type="hidden" name="id" value="${employee.id}"/>

        <label>First Name:</label>
        <input type="text" name="firstName" value="${employee.firstName}">
        <div id="firstNameErr" class="error"></div>

        <label>Last Name:</label>
        <input type="text" name="lastName" value="${employee.lastName}">
        <div id="lastNameErr" class="error"></div>

        <label>Email:</label>
        <input type="email" name="email" value="${employee.email}">
        <div id="emailErr" class="error"></div>

        <label>Gender:</label>
        <div class="gender-options">
            <label><input type="radio" name="gender" value="Male" ${employee.gender == 'Male' ? 'checked' : ''}> Male</label>
            <label><input type="radio" name="gender" value="Female" ${employee.gender == 'Female' ? 'checked' : ''}> Female</label>
            <label><input type="radio" name="gender" value="Other" ${employee.gender == 'Other' ? 'checked' : ''}> Other</label>
        </div>
        <div id="genderErr" class="error"></div>

        <label>Salary:</label>
        <input type="number" name="salary" value="${employee.salary}">
        <div id="salaryErr" class="error"></div>

        <label>Designation:</label>
        <select name="designation">
            <option value="">--Select--</option>
            <option value="Developer" ${employee.designation == 'Developer' ? 'selected' : ''}>Developer</option>
            <option value="Tester" ${employee.designation == 'Tester' ? 'selected' : ''}>Tester</option>
            <option value="Manager" ${employee.designation == 'Manager' ? 'selected' : ''}>Manager</option>
            <option value="HR" ${employee.designation == 'HR' ? 'selected' : ''}>HR</option>
        </select>
        <div id="designationErr" class="error"></div>

        <label>Joining Date:</label>
        <input type="date" name="joiningDate" value="${employee.joiningDate}">
        <div id="joiningDateErr" class="error"></div>

        <label>Address:</label>
        <textarea name="address" rows="3">${employee.address}</textarea>
        <div id="addressErr" class="error"></div>

        <button type="submit">Update Employee</button>
    </form>
</div>

<script>
    function validateForm() {
        let isValid = true;
        document.querySelectorAll('.error').forEach(e => e.innerText = "");

        const form = document.forms["employeeForm"];
        const firstName = form["firstName"].value.trim();
        const lastName = form["lastName"].value.trim();
        const email = form["email"].value.trim();
        const gender = form["gender"].value;
        const salary = form["salary"].value;
        const designation = form["designation"].value;
        const joiningDate = form["joiningDate"].value;
        const address = form["address"].value.trim();

        if (firstName === "") {
            document.getElementById("firstNameErr").innerText = "First name is required";
            isValid = false;
        }

        if (lastName === "") {
            document.getElementById("lastNameErr").innerText = "Last name is required";
            isValid = false;
        }

        if (email === "") {
            document.getElementById("emailErr").innerText = "Email is required";
            isValid = false;
        } else if (!email.match(/^[^@\s]+@[^@\s]+\.[^@\s]+$/)) {
            document.getElementById("emailErr").innerText = "Invalid email format";
            isValid = false;
        }

        if (!gender) {
            document.getElementById("genderErr").innerText = "Select gender";
            isValid = false;
        }

        if (salary === "" || isNaN(salary) || Number(salary) <= 0) {
            document.getElementById("salaryErr").innerText = "Valid salary is required";
            isValid = false;
        }

        if (designation === "") {
            document.getElementById("designationErr").innerText = "Select designation";
            isValid = false;
        }

        if (joiningDate === "") {
            document.getElementById("joiningDateErr").innerText = "Joining date is required";
            isValid = false;
        }

        if (address === "") {
            document.getElementById("addressErr").innerText = "Address is required";
            isValid = false;
        }

        return isValid;
    }
</script>

</body>
</html>
