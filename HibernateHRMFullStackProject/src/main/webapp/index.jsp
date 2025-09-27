<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Management App</title>
    <style>
        /* Reset and font */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #f4f6f9, #e3f2fd);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        header {
            background: linear-gradient(90deg, #0d47a1, #1565c0, #42a5f5);
            color: white;
            padding: 18px 30px;
            text-align: center;
            font-size: 2rem;
            font-weight: bold;
            letter-spacing: 1.2px;
            box-shadow: 0px 3px 8px rgba(0,0,0,0.3);
        }

        nav {
            background: linear-gradient(90deg, #1976d2, #26c6da, #7e57c2);
            display: flex;
            justify-content: center;
            gap: 25px;
            padding: 14px 0;
        }

        nav a {
            text-decoration: none;
            color: white;
            font-weight: 600;
            padding: 10px 18px;
            border-radius: 25px;
            transition: all 0.4s ease;
        }

        nav a:hover {
            background: white;
            color: #1976d2;
            transform: scale(1.05);
        }

        main {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px;
            text-align: center;
        }

        .card {
            background: white;
            padding: 40px 35px;
            border-radius: 16px;
            box-shadow: 0px 6px 16px rgba(0,0,0,0.2);
            width: 380px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0px 10px 24px rgba(0,0,0,0.25);
        }

        .card h2 {
            margin-bottom: 25px;
            color: #0d47a1;
            font-size: 1.8rem;
        }

        .card a {
            display: block;
            margin: 12px 0;
            padding: 14px;
            background: linear-gradient(90deg, #42a5f5, #26c6da);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
        }

        .card a:nth-child(3) {
            background: linear-gradient(90deg, #7e57c2, #ab47bc);
        }

        .card a:hover {
            opacity: 0.9;
            transform: scale(1.05);
        }

        footer {
            background: linear-gradient(90deg, #0d47a1, #1565c0, #42a5f5);
            color: #ddd;
            text-align: center;
            padding: 14px;
            font-size: 0.95rem;
            letter-spacing: 0.5px;
        }

        footer span {
            color: #fff;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <header>
        Employee Management Application
    </header>

    <nav>
        <a href="signup.jsp">Sign Up</a>
        <a href="signin.jsp">Sign In</a>
        <a href="<%=request.getContextPath()%>/EmployeeController?action=list">Home</a>
        
    </nav>

    <main>
        <div class="card">
            <h2>Welcome!</h2>
            <a href="signup.jsp">Create New Account</a>
            <a href="signin.jsp">Login to Your Account</a>
        </div>
    </main>

    <footer>
        Powered by <span>Full Stack Java Developer</span> ©2025 | Developed by <span>Mr. Kiran Jadhav</span>
    </footer>
</body>
</html>
