
<%@page contentType="text/html" pageEncoding="UTF-8"%>
        <%
         session.invalidate();
        
   %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
<body style="text-align:center; font-family:Arial, sans-serif; background: linear-gradient(to right, #3a6186, #89253e); color: white; margin:0; padding:0; height:100vh; display:flex; flex-direction:column; justify-content:center; align-items:center;">

    <h2 style="color:#ffcc00; font-size:28px; margin-bottom:20px;">
        ✅ You have successfully logged out.
       
    </h2>

    <a href="login.html" 
       style="display:inline-block; padding:12px 25px; background:#fff; color:#333; border-radius:8px; font-weight:bold; text-decoration:none; transition:0.3s;">
       Go to Home
    </a>
</body>
</html>
