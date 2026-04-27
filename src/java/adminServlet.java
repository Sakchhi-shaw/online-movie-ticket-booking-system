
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

@WebServlet("/adminServlet")
public class adminServlet extends HttpServlet {

    public void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.setContentType("text/html;charset=UTF-8");
        PrintWriter pw1=res.getWriter();
        String n1=req.getParameter("email");
        String n2=req.getParameter("password");
        try{
             Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","your-username","your-password");
                    
            Statement stmt=con.createStatement();
            String q1="select * from admin where email='"+n1+"' and password='"+n2+"'";
            ResultSet rs=stmt.executeQuery(q1);
            
            if(rs.next()){
                 HttpSession session = req.getSession();
                session.setAttribute("adminEmail", n1);
                 session.setAttribute("userType", "ADMIN");
                 res.sendRedirect("roleRedirect.jsp");
          //res.sendRedirect("AdminChoice.jsp");
            } else {
    pw1.println(
        "<div style='"
        + "max-width:400px;"
        + "margin:50px auto;"
        + "padding:20px;"
        + "background: linear-gradient(135deg, #ff6b6b, #f06595);"
        + "color:white;"
        + "text-align:center;"
        + "font-size:18px;"
        + "font-weight:bold;"
        + "border-radius:10px;"
        + "box-shadow:0 4px 12px rgba(0,0,0,0.3);"
        + "animation:fadeIn 0.8s ease-in-out;'>"
        + "❌ You are not an admin"
        + "</div>"
        + "<style>@keyframes fadeIn {from {opacity:0; transform:translateY(-20px);} to {opacity:1; transform:translateY(0);}}</style>"
    );
}
            
            con.close();
        } catch(Exception e){
            pw1.println(e);
        }
    }
        }
    


