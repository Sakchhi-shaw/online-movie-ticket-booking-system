<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String adminEmail = (String) session.getAttribute("adminEmail");
    if (adminEmail == null) {
        response.sendRedirect("AdminLogin.jsp");
        return;
    }
%>

<h4>Existing Screen Companies</h4>

<table border="1" cellpadding="10" cellspacing="0" style="width:100%; border-collapse:collapse;">
<tr style="background-color:#0073e6; color:white;">
    <th>Company ID</th>
    <th>Company Name</th>
    <th>Head Office</th>
    <th>Contact Number</th>
    <th>Email</th>
    <th>Website</th>
</tr>

<%
    Connection con = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","your-username","your-password");
        stmt = con.createStatement();

        String ql = "SELECT COMPANY_ID, COMPANY_NAME, HEAD_OFFICE, CONTACT_NUMBER, EMAIL, WEBSITE FROM screen_company";
        rs = stmt.executeQuery(ql);

        boolean hasData = false;

        while(rs.next()) {
            hasData = true;
            String id = rs.getString("COMPANY_ID");
            String name = rs.getString("COMPANY_NAME");
            String headOffice = rs.getString("HEAD_OFFICE");
            String contact = rs.getString("CONTACT_NUMBER");
            String email = rs.getString("EMAIL");
            String website = rs.getString("WEBSITE");
%>
<tr>
    <td><%= id %></td>
    <td><%= name %></td>
    <td><%= headOffice != null ? headOffice : "-" %></td>
    <td><%= contact != null ? contact : "-" %></td>
    <td><%= email != null ? email : "-" %></td>
    <td><%= website != null ? website : "-" %></td>
</tr>
<%
        }

        if(!hasData) {
%>
<tr>
    <td colspan="6" style="text-align:center; color:gray;">No screen companies found.</td>
</tr>
<%
        }

    } catch(Exception e) {
%>
<tr>
    <td colspan="6" style="color:red; text-align:center;">Error: <%= e.getMessage() %></td>
</tr>
<%
    } finally {
        try { if(rs != null) rs.close(); } catch(Exception e) {}
        try { if(stmt != null) stmt.close(); } catch(Exception e) {}
        try { if(con != null) con.close(); } catch(Exception e) {}
    }
%>
</table>
<div style="margin-top:20px; text-align:center; display:flex; justify-content:center; gap:15px; flex-wrap:wrap;">
    <a href="screen.jsp" style="
        text-decoration:none;
        background-color:#28a745;
        color:white;
        padding:10px 20px;
        border-radius:5px;
        font-weight:bold;
        transition:0.3s;
    " onmouseover="this.style.backgroundColor='#218838';" onmouseout="this.style.backgroundColor='#28a745';">
        Add New Company
    </a>
    <a href="adminDahboard.jsp" style="
        text-decoration:none;
        background-color:#0073e6;
        color:white;
        padding:10px 20px;
        border-radius:5px;
        font-weight:bold;
        transition:0.3s;
    " onmouseover="this.style.backgroundColor='#005bb5';" onmouseout="this.style.backgroundColor='#0073e6';">
        Admin Dashboard
    </a>

    <a href="adminLogout.jsp" style="
        text-decoration:none;
        background-color:#dc3545;
        color:white;
        padding:10px 20px;
        border-radius:5px;
        font-weight:bold;
        transition:0.3s;
    " onmouseover="this.style.backgroundColor='#c82333';" onmouseout="this.style.backgroundColor='#dc3545';">
        Logout
    </a>
</div>
