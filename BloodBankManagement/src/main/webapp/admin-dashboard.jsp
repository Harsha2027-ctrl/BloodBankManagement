<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bloodbank.model.Donor" %>
<%@ page import="com.bloodbank.model.BloodRequest" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>Admin Dashboard | Blood Bank</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            color: #333;
        }

        /* Top Navigation Bar */
        .navbar {
            background-color: #2c3e50;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .navbar h2 { margin: 0; font-size: 1.5rem; }
        
        .logout-btn {
            color: white;
            text-decoration: none;
            background: #e74c3c;
            padding: 8px 15px;
            border-radius: 5px;
            font-size: 0.9rem;
        }

        .container { padding: 30px; max-width: 1200px; margin: auto; }

        /* Card Section Styling */
        .section-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }

        h3 {
            border-left: 5px solid #d9534f;
            padding-left: 15px;
            margin-top: 0;
            color: #2c3e50;
        }

        /* Table Styling */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th {
            background-color: #ecf0f1;
            color: #2c3e50;
            text-align: left;
            padding: 12px;
            border-bottom: 2px solid #ddd;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #eee;
        }

        tr:hover { background-color: #f9f9f9; }

        /* Status Labels */
        .status-pending { color: #f39c12; font-weight: bold; }
        .status-approved { color: #27ae60; font-weight: bold; }

        /* Button Styling */
        .btn {
            border: none;
            padding: 8px 12px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.2s;
            margin-right: 5px;
        }

        .btn-approve { background-color: #2ecc71; color: white; }
        .btn-approve:hover { background-color: #27ae60; }

        .btn-reject { background-color: #e74c3c; color: white; }
        .btn-reject:hover { background-color: #c0392b; }

    </style>
</head>
<body>

<div class="navbar">
    <h2>Admin Dashboard Control Panel</h2>
    <a href="index.jsp" class="logout-btn">Logout</a>
</div>

<div class="container">

    <div class="section-card">
        <h3>📢 Pending Blood Requests</h3>
        <table>
            <thead>
                <tr>
                    <th>Patient Name</th>
                    <th>Blood Group</th>
                    <th>Units</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% 
                   List<BloodRequest> requests = (List<BloodRequest>) request.getAttribute("requests");
                   if(requests != null && !requests.isEmpty()) {
                       for (BloodRequest r : requests) { 
                %>
                <tr>
                    <td><strong><%= r.getPatientName() %></strong></td>
                    <td><span style="background:#eee; padding:3px 8px; border-radius:3px;"><%= r.getBloodGroup() %></span></td>
                    <td><%= r.getUnits() %> Units</td>
                    <td><span class="status-pending"><%= r.getStatus() %></span></td>
                    <td>
                        <form action="AdminServlet" method="post" style="display:inline;">
                            <input type="hidden" name="reqId" value="<%= r.getId() %>">
                            <input type="hidden" name="action" value="approve">
                            <button type="submit" class="btn btn-approve">Approve</button>
                        </form>
                        <form action="AdminServlet" method="post" style="display:inline;">
                            <input type="hidden" name="reqId" value="<%= r.getId() %>">
                            <input type="hidden" name="action" value="reject">
                            <button type="submit" class="btn btn-reject">Reject</button>
                        </form>
                    </td>
                </tr>
                <% 
                       }
                   } else {
                %>
                <tr><td colspan="5" style="text-align:center; padding:20px;">No new requests found.</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>

    <div class="section-card">
        <h3>🩸 Registered Donors Database</h3>
        <table>
            <thead>
                <tr>
                    <th>Donor Name</th>
                    <th>Blood Group</th>
                    <th>City</th>
                    <th>Last Donation</th>
                </tr>
            </thead>
            <tbody>
                <% 
                   List<Donor> donors = (List<Donor>) request.getAttribute("donors");
                   if(donors != null && !donors.isEmpty()) {
                       for (Donor d : donors) { 
                %>
                <tr>
                    <td><%= d.getName() %></td>
                    <td><strong><%= d.getBloodGroup() %></strong></td>
                    <td><%= d.getCity() %></td>
                    <td><%= d.getLastDonationDate() %></td>
                </tr>
                <% 
                       }
                   } else {
                %>
                <tr><td colspan="4" style="text-align:center; padding:20px;">No donors registered yet.</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>

</div>

</body>
</html>