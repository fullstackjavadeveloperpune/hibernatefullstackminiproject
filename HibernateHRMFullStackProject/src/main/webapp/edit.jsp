<%@page import="com.fullstack.service.IEmployeeService"%>
<%@page import="com.fullstack.entity.Employee"%>
<%@page import="com.fullstack.service.EmployeeServiceImpl"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Employee</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #fdfbfb, #ebedee);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            font-family: "Poppins", sans-serif;
        }

        /* Navbar */
        .navbar {
            background: linear-gradient(90deg, #ff6f61, #24c6dc, #514a9d);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        .navbar-brand {
            font-weight: bold;
            font-size: 1.4rem;
            color: #fff !important;
        }

        /* Card */
        .card {
            border-radius: 16px;
            overflow: hidden;
            background: #ffffff;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
            height: 75vh; /* limit card height */
            display: flex;
            flex-direction: column;
        }
        .card-header {
            background: linear-gradient(90deg, #24c6dc, #ff6f61, #514a9d);
            color: #fff;
            font-weight: bold;
            font-size: 1.2rem;
            flex-shrink: 0;
        }
        .card-body {
            background: #fafafa;
            overflow-y: auto;   /* scroll only inside the form */
            padding: 20px;
        }

        /* Form Inputs */
        .form-label {
            font-weight: 600;
            color: #333;
        }
        .form-control {
            border-radius: 10px;
            border: 1px solid #ddd;
            box-shadow: inset 0 1px 2px rgba(0,0,0,0.05);
        }
        .form-control:focus {
            border-color: #24c6dc;
            box-shadow: 0 0 6px rgba(36,198,220,0.4);
        }

        /* Buttons */
        .btn {
            border-radius: 8px;
            padding: 8px 18px;
            font-weight: 500;
            transition: transform 0.2s;
        }
        .btn:hover {
            transform: scale(1.05);
        }
        .btn-success {
            background: linear-gradient(45deg, #56ab2f, #a8e063);
            border: none;
        }
        .btn-secondary {
            background: linear-gradient(45deg, #6a11cb, #2575fc);
            border: none;
            color: #fff;
        }

        /* Footer */
        footer {
            background: linear-gradient(90deg, #514a9d, #24c6dc, #ff6f61);
            color: #fff;
            text-align: center;
            padding: 14px;
            font-size: 0.95rem;
            margin-top: auto;
        }
        footer span {
            color: #ffe082;
            font-weight: bold;
        }
    </style>
</head>
<body>
<%
    Employee employee = new Employee();
    IEmployeeService employeeServiceImpl = new EmployeeServiceImpl();

    String uid = request.getParameter("empid");
    if (uid != null) {
        int id = Integer.parseInt(uid);
        employee = employeeServiceImpl.findById(id);

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String dob = sdf.format(employee.getEmpDOB());
%>

<!-- Multicolor Navbar -->
<nav class="navbar navbar-expand-lg shadow-sm">
  <div class="container">
    <a class="navbar-brand" href="list.jsp">🌐 HRM System</a>
  </div>
</nav>

<div class="content container mt-4 mb-4">
    <div class="card shadow-lg">
        <div class="card-header">
            ✏️ Edit Employee
        </div>
        <div class="card-body">
            <form method="GET" action="EmployeeController">
                <input type="hidden" name="action" value="edit">

                <div class="mb-3">
                    <label class="form-label">Employee ID</label>
                    <input type="text" class="form-control" name="empid" readonly value="<%=employee.getEmpId()%>">
                </div>

                <div class="mb-3">
                    <label class="form-label">Name</label>
                    <input type="text" class="form-control" name="empname" value="<%=employee.getEmpName()%>">
                </div>

                <div class="mb-3">
                    <label class="form-label">Address</label>
                    <input type="text" class="form-control" name="empaddress" value="<%=employee.getEmpAddress()%>">
                </div>

                <div class="mb-3">
                    <label class="form-label">Salary</label>
                    <input type="text" class="form-control" name="empsalary" value="<%=employee.getEmpSalary()%>">
                </div>

                <div class="mb-3">
                    <label class="form-label">Contact Number</label>
                    <input type="text" class="form-control" name="empcontactnumber" value="<%=employee.getEmpContactNumber()%>">
                </div>

                <div class="mb-3">
                    <label class="form-label">Department</label>
                    <input type="text" class="form-control" name="empdepartment" value="<%=employee.getEmpDepartment()%>">
                </div>

                <div class="mb-3">
                    <label class="form-label">Gender</label>
                    <input type="text" class="form-control" name="empgender" value="<%=employee.getEmpGender()%>">
                </div>

                <div class="mb-3">
                    <label class="form-label">DOB</label>
                    <input type="date" class="form-control" name="empdob" value="<%=dob%>">
                </div>

                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" class="form-control" name="empemailid" value="<%=employee.getEmpEmailId()%>">
                </div>

                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" class="form-control" name="emppassword" value="<%=employee.getEmpPassword()%>">
                </div>

                <div class="text-end mt-3">
                    <button type="submit" class="btn btn-success">💾 Update</button>
                    <a href="<%=request.getContextPath()%>/EmployeeController?action=list" class="btn btn-secondary">⬅ Back</a>
                </div>
            </form>
        </div>
    </div>
</div>

<%
    } else {
        out.println("<div class='container mt-5 alert alert-danger'>❌ Employee ID Not Found</div>");
    }
%>

<!-- Multicolor Footer -->
<footer>
    🌟 Powered by <span>Full Stack Java Developer</span> ©2025 | Designed by <span>Kiran Jadhav</span>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
