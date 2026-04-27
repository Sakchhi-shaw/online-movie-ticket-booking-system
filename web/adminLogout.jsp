<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidate the session
    session.invalidate();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Logged Out</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f0f0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .message-card {
            background: #fff;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            text-align: center;
        }
        .message-card h2 {
            color: #28a745;
            margin-bottom: 20px;
        }
        .message-card a {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: white;
            background: #0073e6;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: bold;
            transition: 0.3s;
        }
        .message-card a:hover {
            background: #005bb5;
        }
    </style>
</head>
<body>
    <div class="message-card">
        <h2>✅ You have successfully logged out!</h2>
        <p>Click below to login again.</p>
        <a href="adminLogin.jsp">Login Again</a>
    </div>
</body>
</html>
