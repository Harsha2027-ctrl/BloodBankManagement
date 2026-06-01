<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Register as Donor | Blood Bank</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            margin: 0;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .register-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            width: 100%;
            max-width: 520px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
        }

        input[type="text"], input[type="number"], input[type="date"], select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 1rem;
            box-sizing: border-box;
        }

        input:focus, select:focus {
            outline: none;
            border-color: #d9534f;
            box-shadow: 0 0 8px rgba(217, 83, 79, 0.2);
        }

        .btn-container {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        .btn-jdbc {
            flex: 1;
            background-color: #2c3e50;
            color: white;
            padding: 15px;
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-hibernate {
            flex: 1;
            background-color: #28a745;
            color: white;
            padding: 15px;
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-jdbc:hover { background-color: #1a252f; }
        .btn-hibernate:hover { background-color: #218838; }

        .back-home {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: #777;
            text-decoration: none;
        }
    </style>
</head>
<body>

<div class="register-card">
    <h2>Donor Registration</h2>

    <form id="donorForm" method="post">
        <div class="form-group">
            <label>Name</label>
            <input type="text" name="name" required>
        </div>
        <div class="form-group">
            <label>Blood Group</label>
            <select name="bloodGroup" required>
                <option>A+</option><option>A-</option><option>B+</option><option>B-</option>
                <option>O+</option><option>O-</option><option>AB+</option><option>AB-</option>
            </select>
        </div>
        <div class="form-group">
            <label>Age</label>
            <input type="number" name="age" required>
        </div>
        <div class="form-group">
            <label>Gender</label>
            <input type="text" name="gender">
        </div>
        <div class="form-group">
            <label>Contact</label>
            <input type="text" name="contact" required>
        </div>
        <div class="form-group">
            <label>Address</label>
            <input type="text" name="address">
        </div>
        <div class="form-group">
            <label>Last Donation Date</label>
            <input type="date" name="lastDonationDate">
        </div>
        <div class="form-group">
            <label>City</label>
            <input type="text" name="city" required>
        </div>

        <div class="btn-container">
            <!-- JDBC Button (Original) -->
            <button type="button" onclick="submitJDBC()" class="btn-jdbc">
                Register with JDBC
            </button>

            <!-- Hibernate Button -->
            <button type="button" onclick="submitHibernate()" class="btn-hibernate">
                Register with Hibernate
            </button>
        </div>
    </form>

    <a href="index.jsp" class="back-home">← Back to Home</a>
</div>

<script>
    function submitJDBC() {
        document.getElementById("donorForm").action = "DonorServlet";
        document.getElementById("donorForm").submit();
    }

    function submitHibernate() {
        document.getElementById("donorForm").action = "HibernateDonorServlet";
        document.getElementById("donorForm").submit();
    }
</script>

</body>
</html>