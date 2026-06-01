<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>System Error | Blood Bank</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #fcfcfc;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .error-card {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.05);
            text-align: center;
            max-width: 450px;
            border-top: 5px solid #f0ad4e; /* Orange warning accent */
        }

        .error-icon {
            font-size: 50px;
            margin-bottom: 20px;
        }

        h2 {
            color: #d9534f;
            margin-top: 0;
            font-size: 1.5rem;
        }

        p {
            color: #666;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        .btn-retry {
            display: inline-block;
            background-color: #337ab7;
            color: white;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: background 0.3s;
        }

        .btn-retry:hover {
            background-color: #286090;
        }

        .db-hint {
            margin-top: 20px;
            font-size: 0.85rem;
            color: #999;
            font-style: italic;
        }
    </style>
</head>
<body>

<div class="error-card">
    <div class="error-icon">⚠️</div>
    <h2>Oops! Something went wrong</h2>
    
    <p>We encountered a problem while processing your request. This is usually due to a database connection timeout or a configuration error.</p>
    
    <a href="index.jsp" class="btn-retry">Return to Home Page</a>
    
    <div class="db-hint">
        Tip: Ensure your MySQL Server is running and the credentials in your DAO are correct.
    </div>
</div>

</body>
</html>