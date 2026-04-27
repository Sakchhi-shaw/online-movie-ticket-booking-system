<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String adminEmail = (String) session.getAttribute("adminEmail");
    if (adminEmail == null) {
        response.sendRedirect("AdminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Screen Companies</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #283e51, #485563);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
            color: #fff;
        }

        .container {
            background: rgba(0,0,0,0.7);
            padding: 30px 40px;
            margin-top: 50px;
            border-radius: 15px;
            width: 500px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.4);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #ffcc00;
        }

        a.logout {
            display: inline-block;
            margin-bottom: 20px;
            color: #ff6b6b;
            text-decoration: none;
            font-weight: bold;
        }
        a.logout:hover {
            text-decoration: underline;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: 500;
        }

        input[type="text"], input[type="email"] {
            width: 100%;
            padding: 10px 12px;
            margin-top: 5px;
            border-radius: 8px;
            border: none;
            outline: none;
        }

        button {
            margin-top: 25px;
            width: 100%;
            padding: 12px;
            background: #ff6b6b;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            color: #fff;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #ff3b3b;
        }

        hr {
            margin: 30px 0;
            border: 1px solid #444;
        }

        .form-group {
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Welcome, Admin: <%= adminEmail %></h2>
    <a class="logout" href="AdminLogout.jsp">Logout</a>
    
    <h3>Screen Company Management</h3>
    <form action="AddScreenCompanyServlet" method="post">
        <div class="form-group">
            <label>Company Name:</label>
            <input type="text" name="companyName" required>
        </div>
        <div class="form-group">
            <label>Location:</label>
            <input type="text" name="location" required>
        </div>
        <div class="form-group">
            <label>Head Office:</label>
            <input type="text" name="headOffice" required>
        </div>
        <div class="form-group">
            <label>Contact Number:</label>
            <input type="text" name="contactNumber">
        </div>
        <div class="form-group">
            <label>Email:</label>
            <input type="email" name="email">
        </div>
        <div class="form-group">
            <label>Website:</label>
            <input type="text" name="website">
        </div>
        <button type="submit">Add Screen Company</button>
    </form>

    <hr>

    
</div>
</body>
</html>
