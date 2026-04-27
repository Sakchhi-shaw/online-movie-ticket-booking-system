import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.annotation.WebServlet;

@WebServlet("/CancelBookingServlet")
public class CancelBookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.setContentType("text/html;charset=UTF-8");
        PrintWriter pw1=res.getWriter();
        String n1=req.getParameter("bookingId");
        try{
            Class.forName("oracle.jdbc.driver.OracleDriver");//to get oracle driver
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","your-username","your-password");
                  
            Statement stmt=con.createStatement();
            String q1="delete from t10 where booking_id='"+n1+"'";
            int x=stmt.executeUpdate(q1);
            if(x>0){
                               pw1.println("<html><head>");
                pw1.println("<style>");
                pw1.println("body { font-family: Arial, sans-serif; text-align: center; padding: 50px; }");
                pw1.println(".success { color: green; font-size: 22px; font-weight: bold; }");
                pw1.println("a { display: inline-block; margin-top: 20px; text-decoration: none; background: #007bff; color: white; padding: 10px 20px; border-radius: 5px; }");
                pw1.println("a:hover { background: #0056b3; }");
                pw1.println("</style>");
                pw1.println("</head><body>");
                pw1.println("<div class='success'> Your booking has been cancelled successfully!</div>");
                pw1.println("<a href='MyBooking.jsp'>Go Back to My Bookings</a>");
                pw1.println("</body></html>");
            }else{
                pw1.println("<html><body><h3 style='color:red;'>❌ Failed to cancel booking. Please try again.</h3>");
                pw1.println("<a href='MyBooking.jsp'>Back</a></body></html>");
            }
            con.close();
        }catch(Exception e){
            pw1.println(e);
        }
//        res.sendRedirect("MyBooking.jsp");

    }

  
}
