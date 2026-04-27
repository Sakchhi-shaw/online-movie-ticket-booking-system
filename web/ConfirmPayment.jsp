<%@ page import="java.sql.*, java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // --- Booking details from Payment.jsp ---
    String movie = request.getParameter("movie");
    String seats = request.getParameter("seats"); // e.g. "A1,A2,B1"
    String hall = request.getParameter("hall");
    String time = request.getParameter("time");
    String totalCost = request.getParameter("totalCost");
    String price = request.getParameter("price");
    String cardNumber = request.getParameter("cardNumber");

    // --- Mask card safely ---
    String maskedCard = "";
    if (cardNumber != null && cardNumber.length() >= 4) {
        maskedCard = "**** **** **** " + cardNumber.substring(cardNumber.length() - 4);
    } else {
        maskedCard = "Invalid Card";
    }

    // --- Generate transaction ID ---
    String transactionId = "TXN" + System.currentTimeMillis();

    // --- Get user email (if logged in) ---
    String userEmail = (String) session.getAttribute("email");
    if (userEmail == null || userEmail.trim().isEmpty()) {
        userEmail = "guest@example.com"; // fallback for demo
    }

    // --- Database Insertion ---
    int insertedCount = 0;
    Connection con = null;
    PreparedStatement ps = null;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "your-username", "your-password");

        String[] seatArray = seats.split(",");

        ps = con.prepareStatement(
            "INSERT INTO t10 (BOOKING_ID, USER_EMAIL, MOVIENAME, SEAT, HALL, SHOWTIME, PRICE, TOTALCOST) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
        );

        for (String seat : seatArray) {
            seat = seat.trim();

            // --- Check duplicate seat ---
            PreparedStatement checkPs = con.prepareStatement(
                "SELECT COUNT(*) FROM t10 WHERE MOVIENAME=? AND HALL=? AND SHOWTIME=? AND SEAT=?"
            );
            checkPs.setString(1, movie);
            checkPs.setString(2, hall);
            checkPs.setString(3, time);
            checkPs.setString(4, seat);
            ResultSet rs = checkPs.executeQuery();
            rs.next();
            int count = rs.getInt(1);
            rs.close();
            checkPs.close();

            if (count > 0) continue; // skip already booked seat

            ps.setString(1, UUID.randomUUID().toString().substring(0, 10));
            ps.setString(2, userEmail);
            ps.setString(3, movie);
            ps.setString(4, seat);
            ps.setString(5, hall);
            ps.setString(6, time);
            ps.setString(7, price);
            ps.setString(8, totalCost);

            ps.executeUpdate();
            insertedCount++;
        }

    } catch (Exception e) {
        e.printStackTrace();
        out.println("<script>alert('Error: " + e.getMessage() + "');</script>");
    } finally {
        try {
            if (ps != null) ps.close();
            if (con != null) con.close();
        } catch (Exception ex) { ex.printStackTrace(); }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Payment Successful</title>
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f4f4f9; text-align: center; padding: 50px; }
        .box { background: white; padding: 30px; border-radius: 15px; display: inline-block; box-shadow: 0 5px 20px rgba(0,0,0,0.2); }
        h2 { color: green; }
        p { margin: 8px 0; font-size: 16px; }
        a { margin: 10px; display: inline-block; padding: 10px 20px; background: #27ae60; color: white; border-radius: 5px; text-decoration: none; }
        a:hover { background: #219150; }
    </style>
</head>
<body>
    <div class="box">
        <h2>✅ Payment Successful!</h2>
seat(s) booked successfully.
       <p><b>Movie:</b> <%= movie %></p>
        <p><b>Seats:</b> <%= seats %></p>
        <p><b>Hall:</b> <%= hall %></p>
        <p><b>Time:</b> <%= time %></p>
        <p><b>Total Paid:</b> ₹<%= totalCost %></p>
        <p><b>Card:</b> <%= maskedCard %></p>
        <p><b>Transaction ID:</b> <%= transactionId %></p>
        <p>🎟️ Your e-ticket has been saved successfully.</p>

        <a href="Movie.jsp">🎬 Book Another Ticket</a>
        <a href="index.html">🏠 Home</a>
        <button onclick="window.print()" 
            style="background:#2980b9;color:white;padding:10px 20px;border:none;border-radius:5px;cursor:pointer;">
            🖨️ Print Ticket
        </button>
    </div>
</body>
</html>
