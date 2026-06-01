<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Admin Login | Blood Bank</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .login-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }

        .login-icon {
            font-size: 50px;
            color: #d9534f;
            margin-bottom: 20px;
        }

        h2 {
            margin-top: 0;
            color: #2c3e50;
            font-size: 1.6rem;
            margin-bottom: 30px;
        }

        .form-group {
            text-align: left;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 1rem;
            box-sizing: border-box;
            transition: all 0.3s ease;
        }

        input:focus {
            outline: none;
            border-color: #d9534f;
            box-shadow: 0 0 8px rgba(217, 83, 79, 0.2);
        }

        input[type="submit"] {
            width: 100%;
            background-color: #2c3e50;
            color: white;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
            margin-top: 10px;
        }

        input[type="submit"]:hover {
            background-color: #1a252f;
        }

        .back-home {
            display: block;
            margin-top: 25px;
            text-decoration: none;
            color: #777;
            font-size: 0.9rem;
        }

        .back-home:hover {
            color: #d9534f;
        }
    </style>
</head>
<body>

<div class="login-card">
    <div class="login-icon">🔐</div>
    <h2>Admin Login</h2>

    <!-- Updated for LoginMVC -->
    <form action="ControllerServlet" method="post">
        <div class="form-group">
            <label>Username</label>
            <input type="text" name="name" placeholder="Enter admin username" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter password" required>
        </div>

        <input type="submit" value="Sign In">
    </form>

    <a href="index.jsp" class="back-home">← Return to Public Site</a>
</div>

</body>
</html>