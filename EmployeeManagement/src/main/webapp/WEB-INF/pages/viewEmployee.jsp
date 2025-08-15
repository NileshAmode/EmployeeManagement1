<%@ page contentType="text/html;charset=UTF-8" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Employee List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f3f3f3;
            padding: 20px;
        }

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .heading {
            font-size: 24px;
        }

        .top-buttons {
            display: flex;
            gap: 12px;
        }

        .home-link {
            text-decoration: none;
            font-size: 18px;
            color: #007bff;
            font-weight: bold;
            display: flex;
            align-items: center;
        }

        .home-link:hover {
            text-decoration: underline;
        }

        .home-link span {
            margin-left: 8px;
        }

        .btn-add {
            background-color: #28a745;
            color: white;
            padding: 8px 14px;
            text-decoration: none;
            border-radius: 4px;
            font-weight: bold;
        }

        .btn-add:hover {
            background-color: #218838;
        }

        table {
            width: 100%;
            background-color: white;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .btn {
            padding: 6px 12px;
            text-decoration: none;
            color: white;
            border-radius: 4px;
        }

        .btn-update {
            background-color: #28a745;
        }

        .btn-delete {
            background-color: #dc3545;
        }

        .msg {
            background-color: #d4edda;
            color: #155724;
            padding: 12px;
            border: 1px solid #c3e6cb;
            border-radius: 4px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="top-bar">
    <div class="heading">Employee List</div>
    <div class="top-buttons">
        <a href="addEmployee" class="btn-add">+ Add Employee</a>
        <a href="home" class="home-link">🏠 <span>Home</span></a>
    </div>
</div>

<c:if test="${not empty msg}">
    <div class="msg">${msg}</div>
</c:if>

<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Full Name</th>
            <th>Email</th>
            <th>Gender</th>
            <th>Salary</th>
            <th>Designation</th>
            <th>Joining Date</th>
            <th>Address</th>
            <th>Update</th>
            <th>Delete</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="emp" items="${employeeList}">
            <tr>
                <td>${emp.id}</td>
                <td>${emp.firstName} ${emp.lastName}</td>
                <td>${emp.email}</td>
                <td>${emp.gender}</td>
                <td>${emp.salary}</td>
                <td>${emp.designation}</td>
                <td>${emp.joiningDate}</td>
                <td>${emp.address}</td>
                <td>
                    <a href="edit/${emp.id}" class="btn btn-update">Update</a>
                </td>
                <td>
                    <a href="delete/${emp.id}" class="btn btn-delete" onclick="return confirm('Are you sure you want to delete this employee?')">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

</body>
</html>
