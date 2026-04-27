
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            
             body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #3a6186, #89253e);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #333;
        }
        .login-box {
            background: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0px 6px 15px rgba(0,0,0,0.3);
            text-align: center;
            width: 350px;
        }
        .login-box h2 {
            margin-bottom: 20px;
            color: #3a6186;
        }
        table {
            width: 100%;
        }
        td {
            padding: 10px;
            font-size: 16px;
            text-align: left;
        }
        input[type="text"], input[type="password"] {
            width: 95%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }
        input[type="submit"] {
            margin-top: 15px;
            width: 100%;
            background: #3a6186;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }
        input[type="submit"]:hover {
            background: #ffcc00;
            color: black;
        }
        .note {
            margin-top: 15px;
            font-size: 14px;
            color: #666;
        }
        </style>
    </head>
    <body>
        <div class="login-box">
        <form method="post" action="LoginServlet">
            <table>
                <tr>
                    <td>Enter Your Email:</td>
                    <td><input type="text" name="check"></td>
                </tr>
                <tr>
                    <td>Enter your Password</td>
                    <td><input type="text" name="check1"></td>
                </tr>
                <tr>
                    <td><input type="submit" value="login"></td>
                </tr>
            </table> 
            
        </form>
            <p class="note">Don’t have an account? <a href="Register.jsp">Register here</a></p>
            <a href="forgotPassword.jsp">Forgot Password?</a>

        </div>
    </body>
</html>
