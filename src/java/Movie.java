import java.io.*; 
import javax.servlet.*; 
import javax.servlet.http.*;
import java.sql.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/Movie")
public class Movie extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8"); // optional
        response.setContentType("text/html"); 
PrintWriter out=response.getWriter();
        String movie = request.getParameter("movie"); 
        String seat = request.getParameter("seats"); 
        int seats = Integer.parseInt(seat);
        String hall = request.getParameter("hall"); 
        String time = request.getParameter("time"); 
        int price = Integer.parseInt(request.getParameter("price")); 
        int totalCost = seats * price;

        try {
            HttpSession ses = request.getSession(false);
            if (ses == null || ses.getAttribute("remail") == null) {
                response.getWriter().println("Please login first to book a movie.");
                return;
            }

            // Save booking info in session
            ses.setAttribute("movie", movie);
            ses.setAttribute("seats", seat);
            ses.setAttribute("hall", hall);
            ses.setAttribute("time", time);
            ses.setAttribute("price", price);
            ses.setAttribute("totalCost", totalCost);

            // Optional: insert into DB
            String n = (String) ses.getAttribute("remail");
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:XE", "your-username", "your-password");
            Statement stmt = con.createStatement(); 
            String q1 = "insert into t10 values(booking_seq.NEXTVAL,'"+n+"','"+movie+"','"+seat+"','"+hall+"','"+time+"','"+price+"','"+totalCost+"')"; 
           int x= stmt.executeUpdate(q1);
            if(x>0){
                out.println("<html><head><title>Booking Confirmed</title>");
            out.println("<style>");
             out.println("body {"); 
             out.println(" font-family: 'Poppins', sans-serif;"); 
             out.println(" background: linear-gradient(to right, #56ab2f, #a8e063);"); 
             out.println(" display: flex;"); 
             out.println(" justify-content: center;"); 
             out.println(" align-items: center;"); 
             out.println(" height: 100vh;"); 
             out.println(" margin: 0;"); 
             out.println("}"); 
             out.println(".box {"); 
             out.println(" background: #fff;"); 
             out.println(" padding: 30px;"); 
             
             out.println(" border-radius: 20px;"); 
             out.println(" box-shadow: 0 10px 25px rgba(0,0,0,0.3);"); 
             out.println(" width: 400px;"); 
             out.println(" text-align: center;"); 
             out.println(" animation: fadeIn 1s;"); 
             out.println("}"); 
             out.println("h2 { color: #2e8b57; margin-bottom: 20px; }");
             out.println("p { font-size: 16px; margin: 8px 0; }"); 
             out.println("a { display: inline-block; margin-top: 20px; padding: 10px 20px;"); 
             out.println("p { font-size: 16px; margin: 8px 0; }");
             out.println("a { display: inline-block; margin-top: 20px; padding: 10px 20px;");
             out.println(" background: #2e8b57; color: #fff; text-decoration: none;"); 
             out.println(" border-radius: 25px; transition: 0.3s; }");
             out.println("a:hover { background: #1c5d3f; transform: scale(1.05); }"); 
             out.println("@keyframes fadeIn { from {opacity:0; transform: scale(0.9);} to {opacity:1; transform: scale(1);} }");
             out.println("</style></head><body>"); 
             out.println("<div class='box'>");
             out.println("<h2>Booking Confirmed!</h2>"); 
             out.println("<p><b>Movie:</b> " + movie + "</p>"); 
             out.println("<p><b>Seats:</b> " + seats + "</p>"); 
             out.println("<p><b>Hall:</b> " + hall + "</p>"); 
             out.println("<p><b>Show Time:</b> " + time + "</p>"); 
             out.println("<p><b>Price per Ticket:</b> Rs" + price + "</p>");
             out.println("<p><b>Total Cost:</b> Rs" + totalCost + "</p>"); 
             out.println("<a href='Movie.jsp'>Book Another Ticket</a>"); 
             out.println("<a href='index.html'>Go To Home</a>"); 
             out.println("<a href='MyBooking.jsp'>Show Your Booking</a>"); 
             out.println("</div>"); 
             out.println("</body></html>"); }
            else{
                out.println("<h3 style='color:red;'>Booking failed. Please try again.</h3>"); 
                out.println("<a href='movie.jsp'>Back to Booking</a>");
            }
            
             con.close();

            // Forward to payment page
            RequestDispatcher rd = request.getRequestDispatcher("checkout.jsp");
            rd.forward(request, response);

        } catch(Exception e) {
            response.getWriter().println(e);
        }
    }
}