
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String userType = (String) session.getAttribute("userType");

    if (userType == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Initialize redirectPage
    String redirectPage = "login.jsp";
    if ("ADMIN".equals(userType)) {
        redirectPage = "AdminChoice.jsp";
    } else if ("USER".equals(userType)) {
        redirectPage = "viewmovie.jsp";
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
  
    <style>
        /* Full-screen gradient background */
        body {
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #1f4037, #99f2c8);
            font-family: 'Poppins', sans-serif;
            color: white;
            overflow: hidden;
        }

        /* Box container */
        .container {
            text-align: center;
            padding: 40px 60px;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 20px;
            backdrop-filter: blur(10px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.5);
        }

        h1 {
            font-size: 2.2rem;
            margin-bottom: 20px;
            animation: fadeIn 1.2s ease forwards;
        }

        p {
            font-size: 1.1rem;
            margin-bottom: 30px;
            animation: fadeIn 1.2s ease forwards;
            animation-delay: 0.3s;
        }

        /* Spinner loader */
        .spinner {
            border: 6px solid rgba(255,255,255,0.3);
            border-top: 6px solid #fff;
            border-radius: 50%;
            width: 50px;
            height: 50px;
            margin: 0 auto;
            animation: spin 1s linear infinite;
        }

        /* Animations */
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        @keyframes fadeIn {
            0% { opacity: 0; transform: translateY(20px);}
            100% { opacity: 1; transform: translateY(0);}
        }
    </style>
    <script>
        // Redirect after 2 seconds
        setTimeout(function() {
            window.location.href = "<%= redirectPage %>";
        }, 2000);
    </script>
</head>
<body>
    <div class="container">
        <h1>Welcome Back!</h1>
        <p>Redirecting you to your dashboard...</p>
        <div class="spinner"></div>
    </div>
</body>

</html>
