<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Blood Bank Management</title>
    <style>
        /* Base Styles */
        body {
            font-family: 'Poppins', 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #eef2f3, #dfe9f3);
            margin: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* 🔥 Updated Hero Header */
        .hero {
            background: linear-gradient(135deg, #1e3c72, #6a11cb);
            color: white;
            width: 100%;
            padding: 70px 20px;
            text-align: center;
            box-shadow: 0 6px 20px rgba(0,0,0,0.2);
            margin-bottom: 40px;
            animation: fadeIn 1s ease-in-out;
            position: relative;
            overflow: hidden;
        }

        /* Glow Effect */
        .hero::after {
            content: "";
            position: absolute;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.15), transparent);
            top: -50%;
            left: -50%;
            animation: moveGlow 6s linear infinite;
        }

        @keyframes moveGlow {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .hero h1 {
            margin: 0;
            font-size: 2.8rem;
            letter-spacing: 1px;
            position: relative;
            z-index: 1;
        }

        .hero p {
            margin-top: 10px;
            font-size: 1.2rem;
            opacity: 0.9;
            position: relative;
            z-index: 1;
        }

        /* Creative Section */
        .creative-section {
            width: 85%;
            max-width: 1000px;
            height: 250px;
            background: linear-gradient(135deg, #ff4b2b, #ff416c);
            border-radius: 20px;
            margin-bottom: 40px;
            color: white;
            text-align: center;
            position: relative;
            overflow: hidden;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        .creative-section h2 {
            font-size: 2rem;
            margin: 0;
            z-index: 2;
        }

        .creative-section p {
            margin-top: 10px;
            font-size: 1.1rem;
            opacity: 0.9;
            z-index: 2;
        }

        /* Floating Drops */
        .drops span {
            position: absolute;
            bottom: -50px;
            width: 20px;
            height: 30px;
            background: rgba(255,255,255,0.7);
            border-radius: 50%;
            animation: floatUp 6s infinite ease-in;
        }

        .drops span:nth-child(1) {
            left: 20%;
            animation-delay: 0s;
        }

        .drops span:nth-child(2) {
            left: 50%;
            animation-delay: 2s;
        }

        .drops span:nth-child(3) {
            left: 75%;
            animation-delay: 4s;
        }

        @keyframes floatUp {
            0% {
                transform: translateY(0) scale(1);
                opacity: 0.8;
            }
            100% {
                transform: translateY(-300px) scale(1.2);
                opacity: 0;
            }
        }

        /* Menu Container */
        .menu-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            width: 85%;
            max-width: 1000px;
        }

        /* Cards */
        .nav-card {
            background: white;
            padding: 30px;
            text-decoration: none;
            color: #333;
            text-align: center;
            border-radius: 15px;
            font-weight: 600;
            font-size: 1.15rem;
            transition: all 0.4s ease;
            box-shadow: 0 6px 15px rgba(0,0,0,0.08);
            position: relative;
            overflow: hidden;
        }

        .nav-card::before {
            content: "";
            position: absolute;
            width: 0;
            height: 100%;
            background: rgba(255, 75, 43, 0.1);
            top: 0;
            left: 0;
            transition: 0.4s;
        }

        .nav-card:hover::before {
            width: 100%;
        }

        .nav-card:hover {
            transform: translateY(-8px) scale(1.03);
            box-shadow: 0 12px 25px rgba(255, 75, 43, 0.3);
            color: #ff4b2b;
        }

        /* Admin Button */
        .admin-link {
            background: linear-gradient(135deg, #141e30, #243b55);
            color: white;
        }

        .admin-link:hover {
            color: #ffd700;
            box-shadow: 0 12px 25px rgba(0,0,0,0.4);
        }

        /* Footer */
        footer {
            margin-top: 60px;
            color: #555;
            font-size: 0.95rem;
            animation: fadeIn 1.5s ease-in-out;
        }

        /* Fade Animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

    </style>
</head>
<body>

    <div class="hero">
        <h1>❤️ Blood Bank Management System</h1>
        <p>Your small effort can save a life</p>
    </div>

    <!-- Creative Section -->
    <div class="creative-section">
        <h2>🩸 Every Drop Counts</h2>
        <p>Join hands to save lives. Your donation matters.</p>

        <div class="drops">
            <span></span>
            <span></span>
            <span></span>
        </div>
    </div>

    <div class="menu-container">
        <a href="donor-register.jsp" class="nav-card">🩸 Register as Donor</a>
        <a href="request-blood.jsp" class="nav-card">📢 Request Blood</a>
        <a href="search-donors.jsp" class="nav-card">🔍 Search Donors</a>
        <a href="login.jsp" class="nav-card admin-link">🔐 Admin Login</a>
    </div>

    <footer>
        &copy; 2026 Blood Bank System
    </footer>

</body>
</html>