<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bloodbank.model.LoginBean" %>
<html>
<head>
    <title>Login Successful | Blood Bank</title>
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

        .success-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            width: 100%;
            max-width: 420px;
            text-align: center;
        }

        .success-icon {
            font-size: 70px;
            color: #28a745;
            margin-bottom: 20px;
        }

        h2 {
            margin: 0 0 15px 0;
            color: #2c3e50;
            font-size: 1.8rem;
        }

        .welcome-text {
            font-size: 1.3rem;
            color: #28a745;
            margin: 20px 0;
            font-weight: bold;
        }

        .btn {
            display: inline-block;
            background-color: #28a745;
            color: white;
            padding: 14px 30px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 1.1rem;
            font-weight: bold;
            margin-top: 20px;
            transition: all 0.3s;
        }

        .btn:hover {
            background-color: #218838;
            transform: translateY(-2px);
        }

        .back-home {
            display: block;
            margin-top: 30px;
            color: #777;
            text-decoration: none;
            font-size: 0.95rem;
        }

        .back-home:hover {
            color: #d9534f;
        }
    </style>
</head>
<body>

<div class="success-card">
    <div class="success-icon">✅</div>
    <h2>Login Successful!</h2>
    
    <%
        LoginBean bean = (LoginBean) request.getAttribute("bean");
        String username = (bean != null) ? bean.getName() : "Admin";
    %>
    
    <p class="welcome-text">Welcome, <%= username %> 👋</p>
    <p style="color:#555; margin:15px 0 25px 0;">You are now logged in to the Blood Bank Admin Panel.</p>
    
    <a href="AdminServlet" class="btn">Go to Admin Dashboard</a>
    <a href="index.jsp" class="back-home">← Back to Home</a>
</div>

</body>
</html>