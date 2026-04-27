<%@ page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
         <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #283048, #859398);
            color: white;
            padding: 30px;
        }
        h1 {
            text-align: center;
            margin-bottom: 30px;
        }
        table {
            width: 80%;
            margin: auto;
            border-collapse: collapse;
            background: white;
            color: black;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }
        th, td {
            padding: 15px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #3a6186;
            color: white;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        .msg {
            text-align: center;
            font-size: 20px;
            margin-top: 20px;
        }
       .back-btn {
            display: inline-block;
            padding: 10px 18px;
            background: #0077b6;
            color: #fff;
            text-decoration: none;
            border-radius: 8px;
            transition: 0.3s;
        }
        .back-btn:hover {
            background: #023e8a;
        }
    </style>
    </head>
    <body>
        <h1>MY BOOKING!</h1>
        <%
            try{
     String s1=(String) session.getAttribute("remail");
     if(s1 == null) {
    out.println("<h1>Please login first to view your bookings.</h1>");
    out.println("<h1><a href='login.jsp'>Login Here</a></h1>");
    return;
}
              Class.forName("oracle.jdbc.driver.OracleDriver");//to get oracle driver
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","your-username","your-password");
                  
            Statement stmt=con.createStatement();
            String q1="select * from t10 where user_email='"+s1+"'";
            ResultSet rs=stmt.executeQuery(q1);
            out.println("<h2>My Bookings</h2>");
            out.println("<table border='1' cellpadding='10'>");
            out.println("<tr><th>Movie</th><th>Seats</th><th>Hall</th><th>Showtime</th><th>Price</th><th>Total Cost</th><th>Cancel Button</th></tr>");
            while(rs.next()){
    out.println("<tr>");
    out.println("<td>" + rs.getString("moviename") + "</td>");
    out.println("<td>" + rs.getInt("seat") + "</td>");
    out.println("<td>" + rs.getString("hall") + "</td>");
    out.println("<td>" + rs.getString("showtime") + "</td>");
    out.println("<td>" + rs.getInt("price") + "</td>");
    out.println("<td>" + rs.getInt("totalcost") + "</td>");
    out.println("<td>");
    out.println("<form action='CancelBookingServlet' method='post'>");
    out.println("<input type='hidden' name='bookingId' value='" + rs.getString("booking_id") + "'>");
    out.println("<input type='submit' value='Cancel Booking'>");
    out.println("</form>");
    out.println("</td>");
    out.println("</tr>");
}
out.println("</table>");
 out.println("<a  class=back-btn href='Movie.jsp'>Book Another Movie</a>");
out.println("<a class=back-btn href='login.html'>Go To Home Page</a>");
            }catch(Exception e){
                out.println(e);
            }
            
            %>

    </body>
</html>
