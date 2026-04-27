
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    public void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.setContentType("text/html;charset=UTF-8");
        PrintWriter pw1=res.getWriter();
        String n1=req.getParameter("email");
        String n2=req.getParameter("name");
        String n3=req.getParameter("passw");
        String n4=req.getParameter("conf");
        String n5=req.getParameter("dob");
        String n6=req.getParameter("addr");
        String n7=req.getParameter("phone");
        try{
            HttpSession ses=req.getSession();
            ses.setAttribute("email", n1); 
            ses.setAttribute("name", n2);
        ses.setAttribute("remail",n1);
              Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","your-username","your-password");
                    
            Statement stmt=con.createStatement();
            String q1="insert into t6 values('"+n1+"','"+n2+"','"+n3+"','"+n4+"','"+n5+"','"+n6+"','"+n7+"')";
            int x=stmt.executeUpdate(q1);
            if (x > 0) {
    pw1.println("<!DOCTYPE html>");
    pw1.println("<html>");
    pw1.println("<head>");
    pw1.println("<title>Registration Successful</title>");
    pw1.println("<style>");
    pw1.println("  @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');");
    pw1.println("  body {");
    pw1.println("    margin: 0; padding: 0; font-family: 'Poppins', sans-serif;");
    pw1.println("    height: 100vh; display: flex; justify-content: center; align-items: center;");
    pw1.println("    background: linear-gradient(270deg, #89f7fe, #66a6ff);");
    pw1.println("    background-size: 400% 400%;");
    pw1.println("    animation: gradientBG 15s ease infinite;");
    pw1.println("    color: #fff;");
    pw1.println("  }");
    pw1.println("  @keyframes gradientBG {");
    pw1.println("    0% {background-position: 0% 50%;}");
    pw1.println("    50% {background-position: 100% 50%;}");
    pw1.println("    100% {background-position: 0% 50%;}");
    pw1.println("  }");
    pw1.println("  .container {");
    pw1.println("    background: rgba(0, 0, 0, 0.6);");
    pw1.println("    padding: 40px 60px; border-radius: 15px;");
    pw1.println("    box-shadow: 0 8px 32px rgba(0,0,0,0.6);");
    pw1.println("    text-align: center;");
    pw1.println("    max-width: 500px;");
    pw1.println("    animation: fadeInScale 1s ease forwards;");
    pw1.println("    opacity: 0;");
    pw1.println("    transform: scale(0.85);");
    pw1.println("  }");
    pw1.println("  @keyframes fadeInScale {");
    pw1.println("    to { opacity: 1; transform: scale(1); }");
    pw1.println("  }");
    pw1.println("  h1 {");
    pw1.println("    font-weight: 600; margin-bottom: 15px; font-size: 2.5rem;");
    pw1.println("  }");
    pw1.println("  h2 {");
    pw1.println("    font-weight: 400; margin-bottom: 30px; font-size: 1.5rem;");
    pw1.println("  }");
    pw1.println("  a {");
    pw1.println("    display: inline-block; margin: 10px 15px;");
    pw1.println("    text-decoration: none;");
    pw1.println("    color: #66a6ff;");
    pw1.println("    background: rgba(255, 255, 255, 0.15);");
    pw1.println("    padding: 12px 30px;");
    pw1.println("    border-radius: 50px;");
    pw1.println("    font-weight: 600;");
    pw1.println("    box-shadow: 0 4px 15px rgba(102, 166, 255, 0.4);");
    pw1.println("    transition: all 0.3s ease;");
    pw1.println("    letter-spacing: 0.04em;");
    pw1.println("  }");
    pw1.println("  a:hover, a:focus {");
    pw1.println("    color: #fff;");
    pw1.println("    background: #66a6ff;");
    pw1.println("    box-shadow: 0 8px 25px rgba(102, 166, 255, 0.8);");
    pw1.println("    transform: scale(1.1);");
    pw1.println("  }");
   pw1.println("</style>");
    pw1.println("</head>");
    pw1.println("<body>");
    pw1.println("  <div class='container'>");
    pw1.println("    <h1>Welcome, " + n2 + "!</h1>");
    pw1.println("    <h2>You have been successfully registered.</h2>");
    pw1.println("    <a href='Movie.jsp'>View Movies</a>");
    pw1.println("    <a href='login.html'>Go to Home</a>");
    pw1.println("    <a href='Register.jsp'>Register Another User</a>");
    pw1.println("  </div>");
    pw1.println("</body>");
    pw1.println("</html>");
} else {
    // Similar styled error page here...
}
con.close();
        }catch(Exception e){
            pw1.println(e);
        }

    }
}
