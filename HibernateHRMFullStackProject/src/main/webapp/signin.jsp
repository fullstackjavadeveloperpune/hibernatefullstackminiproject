<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Sign In | Employee Management</title>
    <style>
        /* Global Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #e3f2fd, #fce4ec, #e8f5e9);
            display: flex;
            flex-direction: column;
            height: 100vh;
        }

        /* Header */
        header {
            background: linear-gradient(90deg, #0d47a1, #1976d2, #42a5f5);
            color: white;
            padding: 18px;
            text-align: center;
            font-size: 1.8rem;
            font-weight: bold;
            box-shadow: 0px 3px 8px rgba(0,0,0,0.3);
            flex-shrink: 0;
            letter-spacing: 1px;
        }

        /* Main */
        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px;
            overflow-y: auto;
        }

        /* Form Card */
        .form-card {
            background: white;
            padding: 35px 40px;
            border-radius: 16px;
            box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
            width: 380px;
            border: 3px solid transparent;
            background-clip: padding-box, border-box;
            background-origin: border-box;
            background-image: linear-gradient(white, white), 
                              linear-gradient(135deg, #42a5f5, #ab47bc, #26c6da);
        }

        .form-card h2 {
            text-align: center;
            color: #0d47a1;
            margin-bottom: 22px;
            font-size: 1.9rem;
        }

        /* Error Message */
        .msg {
            text-align: center;
            margin-bottom: 15px;
            color: red;
            font-weight: bold;
            font-size: 0.95rem;
        }

        /* Labels */
        label {
            font-weight: 600;
            display: block;
            margin-bottom: 6px;
            color: #333;
        }

        /* Inputs */
        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 18px;
            border-radius: 8px;
            border: 1.5px solid #ccc;
            font-size: 15px;
            transition: all 0.3s ease;
        }

        input:focus {
            border-color: #42a5f5;
            outline: none;
            box-shadow: 0px 0px 6px rgba(66,165,245,0.6);
        }

        /* Submit Button */
        .submit-btn {
            width: 100%;
            background: linear-gradient(90deg, #42a5f5, #26c6da, #7e57c2);
            color: white;
            padding: 14px;
            border: none;
            border-radius: 10px;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .submit-btn:hover {
            background: linear-gradient(90deg, #0d47a1, #1976d2, #42a5f5);
            transform: scale(1.05);
            box-shadow: 0px 5px 15px rgba(0,0,0,0.25);
        }

        /* Footer */
        footer {
            background: linear-gradient(90deg, #0d47a1, #1565c0, #42a5f5);
            color: #ddd;
            text-align: center;
            padding: 14px;
            font-size: 0.95rem;
            flex-shrink: 0;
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
        Employee Management - Sign In
    </header>

    <main>
        <div class="form-card">
            <h2>Welcome Back</h2>

            <% if(request.getAttribute("msg") != null){ %>
                <div class="msg"><%= request.getAttribute("msg") %></div>
            <% } %>

            <form action="EmployeeController" method="get">
                <input type="hidden" name="action" value="signin">

                <label>Email</label>
                <input type="email" name="empemailid" required>

                <label>Password</label>
                <input type="password" name="emppassword" required>

                <input type="submit" value="Sign In" class="submit-btn">
            </form>
        </div>
    </main>

    <footer>
        Powered by <span>Full Stack Java Developer</span> ©2025 | Developed by <span>Mr. Kiran Jadhav</span>
    </footer>
</body>
</html>
