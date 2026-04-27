
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import javax.servlet.annotation.WebServlet;

@WebServlet("/feedbackServlet")
public class feedbackServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.setContentType("text/html;charset=UTF-8");
        DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        String submittedOn = LocalDateTime.now().format(dtf);
       PrintWriter pw1=res.getWriter();
       String n1=req.getParameter("satisfaction").trim();
       String n2=req.getParameter("navigation");
       String n3=req.getParameter("performance");
       String n4=req.getParameter("bugs");
String n5 = req.getParameter("issue");
if(n5 == null || n5.trim().isEmpty()) {
    n5 = "N/A";   // default value when no issue reported
}
 
       String n6=req.getParameter("design");
       String n7=req.getParameter("features");
       String n8=req.getParameter("help");
       String n9=req.getParameter("helpDescription");
       if (n9 == null) n9 = "";
       String n10=req.getParameter("recommendation");
       String n11=req.getParameter("suggestions");
       String n12=req.getParameter("comments");
       
       try{
           
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","your-username","your-password");        
            Statement stmt=con.createStatement();
            String q1="insert into t55 values('"+n1+"','"+n2+"','"+n3+"','"+n4+"','"+n5+"','"+n6+"','"+n7+"','"+n8+"','"+n9+"','"+n10+"','"+n11+"','"+n12+"','"+submittedOn+"')";
            int x=stmt.executeUpdate(q1);
            if(x>0){
                  pw1.println("<h2 style='color:green;text-align:center;'>✅ Thank you! Your feedback was submitted successfully.</h2>");
                pw1.println("<table border='1' cellpadding='8' cellspacing='0' style='margin:auto; border-collapse:collapse; width:80%;'>");
                pw1.println("<tr style='background:#0073e6; color:white;'><th>Field</th><th>Your Feedback</th></tr>");

                pw1.println("<tr><td>Satisfaction</td><td>" + n1 + "</td></tr>");
                pw1.println("<tr><td>Navigation</td><td>" + n2 + "</td></tr>");
                pw1.println("<tr><td>Performance</td><td>" + n3 + "</td></tr>");
                pw1.println("<tr><td>Bugs</td><td>" + n4 + "</td></tr>");
                pw1.println("<tr><td>Issue</td><td>" + n5 + "</td></tr>");
                pw1.println("<tr><td>Design</td><td>" + n6 + "</td></tr>");
                pw1.println("<tr><td>Features</td><td>" + n7 + "</td></tr>");
                pw1.println("<tr><td>Help</td><td>" + n8 + "</td></tr>");
                pw1.println("<tr><td>Help Description</td><td>" + n9 + "</td></tr>");
                pw1.println("<tr><td>Recommendation</td><td>" + n10 + "</td></tr>");
                pw1.println("<tr><td>Suggestions</td><td>" + n11 + "</td></tr>");
                pw1.println("<tr><td>Comments</td><td>" + n12 + "</td></tr>");
                pw1.println("<tr><td>Submitted On</td><td>" + submittedOn + "</td></tr>");
  
                pw1.println("</table>");
               pw1.println("<p style='text-align:center; font-size:16px; font-family:Arial, sans-serif; color:#555; margin-top:15px; animation: fadeIn 1.5s ease-in-out;'>");
pw1.println("You will be redirected to the Thank You page in 5 seconds<span class='dots'>...</span></p>");

pw1.println("<style>");
pw1.println("@keyframes fadeIn { from {opacity:0;} to {opacity:1;} }");
pw1.println("@keyframes blink { 0% {opacity:0;} 50% {opacity:1;} 100% {opacity:0;} }");
pw1.println(".dots { animation: blink 1.5s infinite; }");
pw1.println("</style>");

                pw1.println("<script>");
                pw1.println("setTimeout(function(){ window.location.href='thankyou.jsp'; }, 5000);");
                pw1.println("</script>");

            }else{
                pw1.println("<h2 style='color:red;text-align:center;'>Feedback submission failed. Please try again.</h2>");
            }
        con.close();   
       }catch(Exception e){
           pw1.println(e);
       }
    }

   
}
