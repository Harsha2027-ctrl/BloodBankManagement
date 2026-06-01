<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Login Failed | Blood Bank</title>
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

        .error-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            width: 100%;
            max-width: 420px;
            text-align: center;
        }

        .error-icon {
            font-size: 70px;
            color: #d9534f;
            margin-bottom: 20px;
        }

        h2 {
            margin: 0 0 15px 0;
            color: #d9534f;
            font-size: 1.8rem;
        }

        p {
            color: #555;
            font-size: 1.1rem;
            margin-bottom: 30px;
        }

        .btn {
            display: inline-block;
            background-color: #d9534f;
            color: white;
            padding: 14px 30px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 1.1rem;
            font-weight: bold;
            transition: all 0.3s;
        }

        .btn:hover {
            background-color: #c9302c;
            transform: translateY(-2px);
        }

        .back-home {
            display: block;
            margin-top: 30px;
            color: #777;
            text-decoration: none;
            font-size: 0.95rem;
        }
    </style>
</head>
<body>

<div class="error-card">
    <div class="error-icon">❌</div>
    <h2>Login Failed</h2>
    <p>Sorry! Username or Password is incorrect.</p>
    
    <a href="login.jsp" class="btn">Try Again</a>
    <a href="index.jsp" class="back-home">← Return to Public Site</a>
</div>

</body>
</html>