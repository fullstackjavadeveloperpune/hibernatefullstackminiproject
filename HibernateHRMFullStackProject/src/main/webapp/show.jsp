<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html lang="en">
<head>
<title>Employee List</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<style>
    body {
        background: linear-gradient(135deg, #f6f9fc, #eef2f3);
        display: flex;
        flex-direction: column;
        min-height: 100vh;
        font-family: "Poppins", sans-serif;
    }

    /* Navbar */
    .navbar {
        background: linear-gradient(90deg, #ff6f61, #fddb92, #24c6dc);
        box-shadow: 0 3px 10px rgba(0,0,0,0.15);
    }
    .navbar-brand {
        font-weight: bold;
        font-size: 1.4rem;
        color: #fff !important;
    }
    .nav-link {
        color: #fff !important;
        font-weight: 500;
        margin-left: 10px;
    }
    .nav-link:hover {
        text-decoration: underline;
    }

    /* Card */
    .card {
        border-radius: 16px;
        overflow: hidden;
        background: #fff;
        box-shadow: 0 6px 20px rgba(0,0,0,0.1);
    }
    .card-header {
        background: linear-gradient(90deg, #24c6dc, #514a9d, #ff6f61);
        color: #fff;
        font-weight: bold;
        font-size: 1.2rem;
    }
    .card-footer {
        background: #f8f9fa;
        border-top: none;
    }

    /* Table */
    .table th {
        position: sticky;
        top: 0;
        background: linear-gradient(90deg, #514a9d, #24c6dc);
        color: #fff !important;
        text-align: center;
    }
    .table td {
        text-align: center;
        vertical-align: middle;
    }
    .table-hover tbody tr:hover {
        background: #e3f2fd;
        transition: 0.3s;
    }
    .table-striped tbody tr:nth-of-type(odd) {
        background-color: #f9f9f9;
    }

    /* Buttons */
    .btn-sm {
        padding: 6px 12px;
        font-size: 0.85rem;
        border-radius: 8px;
        transition: transform 0.2s;
    }
    .btn-sm:hover {
        transform: scale(1.05);
    }
    .btn-gradient {
        background: linear-gradient(45deg, #ff6f61, #ff9966);
        border: none;
        color: #fff;
    }
    .btn-gradient:hover {
        background: linear-gradient(45deg, #ff512f, #dd2476);
    }
    .btn-warning {
        background: linear-gradient(45deg, #fddb92, #d1fdff);
        color: #000;
        border: none;
    }
    .btn-danger {
        background: linear-gradient(45deg, #ff416c, #ff4b2b);
        border: none;
        color: #fff;
    }
    .btn-logout {
        border-radius: 30px;
        padding: 6px 16px;
        font-weight: 500;
        transition: all 0.3s ease-in-out;
    }
    .btn-logout:hover {
        transform: scale(1.05);
        background-color: #dc3545 !important;
        color: #fff !important;
    }

    /* Footer */
    footer {
        background: linear-gradient(90deg, #24c6dc, #514a9d, #ff6f61);
        color: #fff;
        text-align: center;
        padding: 16px;
        font-size: 1rem;
        margin-top: auto;
    }
    footer span {
        font-weight: bold;
        color: #ffe082;
    }
</style>
</head>
<body>

<header>
    <nav class="navbar navbar-expand-md">
        <div class="container">
            <a href="http://www.fullstackjavadeveloper.in" class="navbar-brand">HRM System 🌐</a>
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item">
                    <a href="<%=request.getContextPath()%>/EmployeeController?action=list" class="nav-link active">Employees</a>
                </li>
                <li class="nav-item ms-3">
                    <a href="index.jsp" class="btn btn-danger btn-sm btn-logout">
                        <i class="bi bi-box-arrow-right"></i> Logout
                    </a>
                </li>
            </ul>
        </div>
    </nav>
</header>

<main class="container mt-5">
    <div class="card shadow-lg border-0">
        <div class="card-header d-flex justify-content-between align-items-center flex-wrap">
            <h4 class="mb-2 mb-md-0">👨‍💼 Employee Directory</h4>
            <div class="d-flex flex-wrap gap-2">
                <!-- Search Form -->
                <form action="EmployeeController" method="get" class="d-flex gap-2">
                    <input type="hidden" name="action" value="searchbyname" />
                    <input type="text" name="empname" class="form-control form-control-sm" placeholder="Search by Name" required />
                    <button type="submit" class="btn btn-gradient btn-sm">🔍 Search</button>
                </form>
                <!-- Add Employee Button -->
                <a href="signup.jsp" class="btn btn-gradient btn-sm">➕ Add Employee</a>
            </div>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-bordered table-hover table-striped mb-0">
                    <thead>
                        <tr>
                            <th><a href="EmployeeController?action=sortbyid" class="text-white">Id</a></th>
                            <th><a href="EmployeeController?action=sortbyname" class="text-white">Name</a></th>
                            <th>Address</th>
                            <th><a href="EmployeeController?action=sortbysalary" class="text-white">Salary</a></th>
                            <th>Contact</th>
                            <th><a href="EmployeeController?action=sortbydept" class="text-white">Department</a></th>
                            <th><a href="EmployeeController?action=sortbygender" class="text-white">Gender</a></th>
                            <th><a href="EmployeeController?action=sortbydob" class="text-white">DOB</a></th>
                            <th>Email</th>
                            <th>Password</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="employee" items="${empList}">
                            <tr>
                                <td>${employee.empId}</td>
                                <td>${employee.empName}</td>
                                <td>${employee.empAddress}</td>
                                <td>₹ ${employee.empSalary}</td>
                                <td>${employee.empContactNumber}</td>
                                <td>${employee.empDepartment}</td>
                                <td>${employee.empGender}</td>
                                <td><fmt:formatDate value="${employee.empDOB}" type="date" pattern="dd-MM-yyyy" /></td>
                                <td>${employee.empEmailId}</td>
                                <td>${employee.empPassword}</td>
                                <td>
                                    <a href="EmployeeController?action=edit_form&empid=${employee.empId}" class="btn btn-warning btn-sm">✏️ Edit</a>
                                    <a href="EmployeeController?action=deletebyid&empid=${employee.empId}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this employee?');">🗑️ Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
        <div class="card-footer text-end">
            <a href="EmployeeController?action=deleteall" class="btn btn-danger btn-sm" onclick="return confirm('⚠️ This will delete ALL employees. Continue?');">🗑️ Delete All</a>
        </div>
    </div>
</main>

<footer>
    🌟 Powered by <span>Full Stack Java Developer</span> ©2025 | Designed by <span>Kiran Jadhav</span>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
