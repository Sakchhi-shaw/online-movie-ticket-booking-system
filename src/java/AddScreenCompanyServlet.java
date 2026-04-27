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

@WebServlet("/AddScreenCompanyServlet")
public class AddScreenCompanyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8"); 
        response.setContentType("text/html;charset=UTF-8"); 
        PrintWriter out = response.getWriter();

        // Get form values
        String companyName = request.getParameter("companyName");
        String headOffice = request.getParameter("location"); // Use location for HEAD_OFFICE
        String contactNumber = request.getParameter("contactNumber");
        String email = request.getParameter("email");
        String website = request.getParameter("website");

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:XE", "your-username", "your-password");

            Statement stmt = con.createStatement();

            String insertQuery = "INSERT INTO SCREEN_COMPANY "
                    + "(COMPANY_ID, COMPANY_NAME, HEAD_OFFICE, CONTACT_NUMBER, EMAIL, WEBSITE) "
                    + "VALUES (booking_seq.NEXTVAL, '"
                    + companyName + "', '"
                    + headOffice + "', '"
                    + contactNumber + "', '"
                    + email + "', '"
                    + website + "')";

            int x = stmt.executeUpdate(insertQuery);

            if (x > 0) {
                out.println("<!DOCTYPE html>");
                out.println("<html><head><title>Success</title>");
                out.println("<style>");
                out.println("body{font-family:Arial,sans-serif; display:flex; justify-content:center; align-items:center; height:100vh; background:#f0f0f0;}");
                out.println(".card{background:#fff; padding:30px; border-radius:10px; box-shadow:0 4px 12px rgba(0,0,0,0.2); text-align:center;}");
                out.println(".card h2{color:green;}");
                out.println(".card a{display:inline-block; margin-top:20px; text-decoration:none; color:#0073e6; font-weight:bold;}");
                out.println(".card .btn {display:inline-block; margin:10px 10px; padding:10px 20px; background:#0073e6; color:white; text-decoration:none; border-radius:6px; font-weight:bold; transition:0.3s;}");
                out.println(".card .btn:hover {background:#005bb5; transform:translateY(-2px);}");
                out.println("</style></head><body>");
                out.println("<div class='card'>");
                out.println("<h2>✅ Screen Company Added Successfully!</h2>");
                out.println("<p>Company: " + companyName + "</p>");
               // out.println("<a href='screen.jsp'>Back to Screen Companies</a>");
                out.println("<p>What would you like to do next?</p>");
        out.println("<a class='btn' href='screen.jsp'>Add More Companies</a>");
       out.println("<a class='btn' href='adminDahboard.jsp'>Go to Admin Dashboard</a>");
       out.println("<a  class='btn'href='ViewScreenCompany.jsp'>View All Companies</a>");
                out.println("</div></body></html>");
            } else {
                out.println("<h3 style='color:red;'>❌ Failed to add Screen Company.</h3>");
            }

            con.close();

        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}
