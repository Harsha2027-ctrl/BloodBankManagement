<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bloodbank.model.Donor" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>Search Donors | Blood Bank</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 20px;
            color: #333;
        }

        /* Top Header Area */
        .header-area {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1000px;
            margin: 0 auto 20px auto;
        }

        .back-home {
            text-decoration: none;
            color: #d9534f;
            font-weight: 600;
            padding: 8px 15px;
            border: 1px solid #d9534f;
            border-radius: 5px;
            transition: 0.3s;
        }

        .back-home:hover {
            background-color: #d9534f;
            color: white;
        }

        /* Search Card */
        .search-card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            max-width: 1000px;
            margin: 0 auto 30px auto;
            border-top: 5px solid #d9534f;
        }

        .search-form {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            align-items: flex-end;
        }

        .form-group {
            flex: 1;
            min-width: 200px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
        }

        input[type="text"] {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 1rem;
            box-sizing: border-box;
        }

        button[type="submit"] {
            background-color: #d9534f;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        button[type="submit"]:hover {
            background-color: #c9302c;
        }

        /* Table Styling */
        .results-container {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            max-width: 1000px;
            margin: 0 auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th {
            background-color: #f8f9fa;
            color: #2c3e50;
            text-align: left;
            padding: 15px;
            border-bottom: 2px solid #dee2e6;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #eee;
        }

        tr:hover {
            background-color: #fcfcfc;
        }

        .no-results {
            color: #d9534f;
            padding: 30px;
            text-align: center;
            font-weight: bold;
        }

        .status-msg {
            text-align: center;
            color: #777;
            padding: 30px;
        }
    </style>
</head>
<body>

    <div class="header-area">
        <h2 style="margin:0;">🔍 Find Donors</h2>
        <a href="index.jsp" class="back-home">← Back to Home</a>
    </div>

    <div class="search-card">
        <form action="SearchServlet" method="get" class="search-form">
            <div class="form-group">
                <label>Blood Group</label>
                <input type="text" name="bloodGroup" placeholder="e.g. O+">
            </div>
            <div class="form-group">
                <label>City</label>
                <input type="text" name="city" placeholder="e.g. Bengaluru">
            </div>
            <button type="submit">Search Database</button>
        </form>
    </div>

    <div class="results-container">
        <h3>Search Results</h3>
        <table>
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Blood Group</th>
                    <th>Age</th>
                    <th>City</th>
                    <th>Contact</th>
                </tr>
            </thead>
            <tbody>
            <% 
                List<Donor> donors = (List<Donor>) request.getAttribute("donors");
                
                if (donors != null && !donors.isEmpty()) {
                    for (Donor d : donors) { 
            %>
                <tr>
                    <td><strong><%= d.getName() %></strong></td>
                    <td><span style="background:#fce4e4; color:#d9534f; padding:4px 10px; border-radius:4px; font-weight:bold;"><%= d.getBloodGroup() %></span></td>
                    <td><%= d.getAge() %></td>
                    <td><%= d.getCity() %></td>
                    <td><%= d.getContact() %></td>
                </tr>
            <% 
                    }
                } else if (donors != null) { 
            %>
                <tr>
                    <td colspan="5" class="no-results">No donors found matching your search.</td>
                </tr>
            <% 
                } else { 
            %>
                <tr>
                    <td colspan="5" class="status-msg">Enter a blood group or city above and click "Search Database".</td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>

</body>
</html>