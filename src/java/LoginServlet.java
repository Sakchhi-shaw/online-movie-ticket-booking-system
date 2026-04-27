
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.setContentType("text/html;");
        PrintWriter pw1=res.getWriter();
        String email=req.getParameter("check");
String pass=req.getParameter("check1");
try{
                HttpSession ses=req.getSession();
         String n1=(String)ses.getAttribute("name");
          ses.setAttribute("remail",email);
         Class.forName("oracle.jdbc.driver.OracleDriver");//to get oracle driver
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","your-username","your-password");
                    //we write thin as other name of jdbcdriver is thin driver and 1521 is port where oracle is running then give username and password
            Statement stmt=con.createStatement();
            String q1="select * from t6 where e_id='"+email+"'and e_pass='"+pass+"'";
            ResultSet rs=stmt.executeQuery(q1);
            if(rs.next()){
                  HttpSession session = req.getSession();
                  session.setAttribute("userEmail", email);
                   session.setAttribute("userType", "USER");
                   res.sendRedirect("roleRedirect.jsp");
                pw1.println("<html><head><style>");
                pw1.println("body { font-family: Arial; background: linear-gradient(to right,#3a6186,#89253e); color:white; text-align:center; }");
pw1.println(".box { margin:100px auto; background:#fff; color:#333; padding:30px; border-radius:12px; width:400px; box-shadow:0 6px 15px rgba(0,0,0,0.3); }");
pw1.println(".btn { display:inline-block; margin-top:20px; padding:10px 20px; background:#3a6186; color:white; border:none; border-radius:6px; text-decoration:none; font-weight:bold; }");
pw1.println(".btn:hover { background:#ffcc00; color:black; }");
pw1.println("</style></head><body>");
pw1.println("<div class='box'>");
 pw1.println("<h1>Once Again Welcome "+n1+" !</h1>");
pw1.println("<p>You have successfully logged in to the Online Movie Ticket Booking System.</p>");
pw1.println("<a href='Movie.jsp' class='btn'>View Movies</a>");
pw1.println("</div>");
pw1.println("</body></html>");
            }else{
                pw1.println("<html><head><style>");
pw1.println("body { font-family: Arial; background:#ffdddd; text-align:center; padding-top:100px; }");
pw1.println(".error { background:#fff; padding:20px; border:2px solid red; display:inline-block; border-radius:10px; }");
pw1.println("a { color:#3a6186; font-weight:bold; text-decoration:none; }");
pw1.println("a:hover { color:#89253e; }");
pw1.println("</style></head><body>");

pw1.println("<div class='error'>");
pw1.println("<h2>❌ Invalid Email or Password!</h2>");
pw1.println("<p>Please try again.</p>");
pw1.println("<a href='login.jsp'>Go Back to Login</a>");
pw1.println("</div>");

pw1.println("</body></html>");
con.close();
            }
}catch(Exception e){
    pw1.println(e);
}
    }

   
}
