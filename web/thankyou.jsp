<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Thank You</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f6f9fc, #dde4ea);
            color: #333;
        }

        .card {
            background: #fff;
            padding: 40px 50px;
            border-radius: 16px;
            text-align: center;
            animation: fadeIn 1s ease-in-out;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        }

        .checkmark {
            font-size: 70px;
            color: #4CAF50;
            animation: pop 0.6s ease forwards;
        }

        h1 {
            font-size: 28px;
            margin: 20px 0 10px;
            color: #222;
        }

        p {
            font-size: 16px;
            color: #555;
            margin-bottom: 25px;
        }

        .btn {
            background: #4CAF50;
            color: #fff;
            padding: 12px 24px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }

        .btn:hover {
            background: #3e8e41;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(30px);}
            to {opacity: 1; transform: translateY(0);}
        }

        @keyframes pop {
            0% { transform: scale(0.5); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }
    </style>
</head>
<body>
    <div class="card">
        <div class="checkmark">✅</div>
        <h1>Thank You!</h1>
        <p>Your feedback has been received successfully. We appreciate your time!</p>
        <a href="login.html" class="btn">Back to Home</a>
    </div>
</body>
</html>
