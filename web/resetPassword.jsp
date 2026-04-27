<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <form method="post" action="ResetPasswordServlet">
            <h1>Update Your Password</h1> 
            <table>
                <tr>
                    <td>Enter your new Password:</td>
                    <td><input type="password" name="n1">
                </tr>
                 <tr>
                    <td>Confirm New Password::</td>
                    <td><input type="password" name="n2">
                </tr>
                <tr>
                    <td><input type="submit" value="submit"></td>
                </tr>
            </table>
        </form>
    </body>
</html>