<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Success | Blood Bank</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .success-card {
            background: white;
            padding: 50px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            text-align: center;
            max-width: 400px;
            border-top: 8px solid #2ecc71; /* Success Green */
        }

        .success-icon {
            font-size: 60px;
            color: #2ecc71;
            margin-bottom: 20px;
        }

        h2 {
            color: #2c3e50;
            margin-top: 0;
            font-size: 1.8rem;
        }

        .message {
            color: #666;
            font-size: 1.1rem;
            margin-bottom: 30px;
        }

        .btn-home {
            display: inline-block;
            background-color: #2c3e50;
            color: white;
            padding: 12px 30px;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            transition: background 0.3s, transform 0.2s;
        }

        .btn-home:hover {
            background-color: #1a252f;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<div class="success-card">
    <div class="success-icon">✅</div>
    <h2>Great!</h2>
    
    <div class="message">
        <%= request.getParameter("msg") != null ? request.getParameter("msg") : "Your request has been processed successfully." %>
    </div>
    
    <a href="index.jsp" class="btn-home">Back to Home</a>
</div>

</body>
</html>