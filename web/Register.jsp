<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
            <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #43cea2, #185a9d);
            color: white;
            text-align: center;
            margin: 0;
            padding: 0;
        }
        h2 {
            margin-top: 40px;
        }
        form {
            background: rgba(0,0,0,0.5);
            display: inline-block;
            padding: 25px;
            border-radius: 10px;
            margin-top: 20px;
        }
        input {
            margin: 10px;
            padding: 10px;
            width: 250px;
            border-radius: 5px;
            border: none;
        }
        input[type="submit"] {
            background: #ffcc00;
            color: black;
            font-weight: bold;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background: #ffaa00;
        }
        a{
            text-decoration: none;
            font-size: 40px;
        }
    </style>
    </head>
    <body>
        <form method="post" action="RegisterServlet">
            <table>
                                <tr>
                    <td>Enter your Valid Email ID:</td>
                    <td><input type="text" name="email"></td>
                </tr>
                <tr>
                    <td>Enter Your Name:</td>
                    <td><input type="text" name="name"></td>
                </tr>
                <tr>
                <td>Enter your password:</td>
                 <td><input type="password" name="passw"></td>
                </tr>
                 <tr>
                    <td>Confirm Password</td>
                    <td><input type="password" name="conf"></td>
                </tr>
                <tr>
                    <td>Enter Your Date Of Birth</td>
                    <td><input type="date" name="dob"></td>
                </tr> 
                <tr>
                    <td>Address</td>
                    <td><input type="textArea" name="addr"></td>
                </tr>
                                <tr>
                    <td>Phone Number</td>
                    <td><input type="text" name="phone"></td>
                </tr>
                <tr>
                    <td><input type="submit" value="Register"</td>
                </tr>
            </table>
            <h1><a href="index.html">Go to Home</a></h1>
        </form>
    </body>
</html>