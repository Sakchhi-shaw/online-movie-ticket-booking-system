
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;

@WebServlet("/forgotPasswordServlet")
public class forgotPasswordServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.setContentType("text/html;charset=UTF-8");
        PrintWriter pw1=res.getWriter();
        String email=req.getParameter("n5");
        try{
//           HttpSession ses=req.getSession();
//            ses.getAttribute("remail");
            Class.forName("oracle.jdbc.driver.OracleDriver");//to get oracle driver
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","your-username","your-password");
                  
            Statement stmt=con.createStatement();
            String q1="select * from t6 where e_id='"+email+"'";
            ResultSet rs=stmt.executeQuery(q1);
            if(rs.next()){
              HttpSession session = req.getSession();
                session.setAttribute("remail", email);
               res.sendRedirect("resetPassword.jsp");
                
            }else{
                pw1.println("Email not Registered!");
            }
            con.close();
        }catch(Exception e){
            pw1.println(e);
        }

    }

}
