<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Post Blood Request | Blood Bank</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .request-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 450px;
            border-top: 8px solid #d9534f;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 25px;
            font-size: 1.7rem;
        }

        .form-group {
            margin-bottom: 15px;
            text-align: left;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
            color: #444;
        }

        input[type="text"],
        input[type="number"],
        select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 1rem;
            box-sizing: border-box;
            transition: all 0.3s;
        }

        input:focus, select:focus {
            outline: none;
            border-color: #d9534f;
            box-shadow: 0 0 8px rgba(217, 83, 79, 0.15);
        }

        input[type="submit"] {
            width: 100%;
            background-color: #d9534f;
            color: white;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
            margin-top: 15px;
        }

        input[type="submit"]:hover {
            background-color: #c9302c;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            text-decoration: none;
            color: #888;
            font-size: 0.9rem;
        }

        .back-link:hover {
            color: #d9534f;
        }
    </style>
</head>
<body>

<div class="request-card">
    <h2>📢 Request Blood</h2>
    
    <form action="RequestServlet" method="post">
        <div class="form-group">
            <label>Patient Name</label>
            <input type="text" name="patientName" placeholder="Full name of patient" required>
        </div>

        <div style="display: flex; gap: 15px;">
            <div class="form-group" style="flex: 1;">
                <label>Blood Group</label>
                <select name="bloodGroup">
                    <option>A+</option><option>A-</option><option>B+</option><option>B-</option>
                    <option>O+</option><option>O-</option><option>AB+</option><option>AB-</option>
                </select>
            </div>
            <div class="form-group" style="flex: 1;">
                <label>Units Needed</label>
                <input type="number" name="units" placeholder="Units" required>
            </div>
        </div>

        <div class="form-group">
            <label>Hospital Name</label>
            <input type="text" name="hospital" placeholder="Enter hospital name and branch">
        </div>

        <div class="form-group">
            <label>Contact Number</label>
            <input type="text" name="contact" placeholder="Emergency contact number" required>
        </div>

        <input type="submit" value="Submit Urgent Request">
    </form>
    
    <a href="index.jsp" class="back-link">← Back to Main Menu</a>
</div>

</body>
</html>