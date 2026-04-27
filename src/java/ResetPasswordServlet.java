
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.sql.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.setContentType("text/html;charset=UTF-8");
        PrintWriter pw1=res.getWriter();
        String npass=req.getParameter("n1");
        String cpass=req.getParameter("n2");
        try{
            HttpSession ses=req.getSession();
            String n=(String)ses.getAttribute("remail");
             Class.forName("oracle.jdbc.driver.OracleDriver");//to get oracle driver
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","your-username","your-password");
                  
            Statement stmt=con.createStatement();
            String q1="update t6 set e_pass='"+npass+"',e_conf='"+cpass+"' where e_id='"+n+"'";
            int x=stmt.executeUpdate(q1);
            if(x>0){
                 pw1.println("<html><body bgcolor='lightgreen' align='center'>");
                pw1.println("<h1>Password Reset Successfully!</h1>");
                pw1.println("<h2><a href='login.jsp'>Login Now</a><h2>");
                pw1.println("</body></html>");
            }else{
                pw1.println("Error updating password!");
            }
            con.close();
        }catch(Exception e){
            pw1.println(e);
        }
    }

   

}
