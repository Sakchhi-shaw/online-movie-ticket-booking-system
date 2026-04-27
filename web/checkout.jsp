<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String movie = request.getParameter("movie");
    String seats = request.getParameter("seats");
    String hall = request.getParameter("hall");
    String time = request.getParameter("time");
    String totalPrice = request.getParameter("totalPrice");

    // Optionally, you can calculate price per ticket
    int numSeats = (seats != null && !seats.isEmpty()) ? Integer.parseInt(seats) : 0;
    int pricePerTicket = (numSeats > 0) ? Integer.parseInt(totalPrice) / numSeats : 0;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #56ab2f, #a8e063);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .box {
            background: #fff;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.3);
            width: 400px;
            text-align: center;
        }
        h2 { color: #2e8b57; margin-bottom: 20px; }
        p { font-size: 16px; margin: 8px 0; }
        button {
            margin-top: 20px;
            padding: 10px 20px;
            background: #2e8b57;
            color: #fff;
            border: none;
            border-radius: 25px;
            cursor: pointer;
        }
        button:hover { background: #1c5d3f; transform: scale(1.05); }
    </style>
</head>
<body>
<div class="box">
    <h2>Checkout</h2>

    <p><b>Movie:</b> <%= movie %></p>
    <p><b>Seats:</b> <%= seats %></p>
    <p><b>Hall:</b> <%= hall %></p>
    <p><b>Show Time:</b> <%= time %></p>
    <p><b>Price per Ticket:</b> Rs <%= pricePerTicket %></p>
    <p><b>Total Cost:</b> Rs <%= totalPrice %></p>

    <!-- Proceed to Payment form -->
    <form action="Payment.jsp" method="post">
        <input type="hidden" name="movie" value="<%= movie %>">
        <input type="hidden" name="seats" value="<%= seats %>">
        <input type="hidden" name="hall" value="<%= hall %>">
        <input type="hidden" name="time" value="<%= time %>">
        <input type="hidden" name="price" value="<%= pricePerTicket %>">
        <input type="hidden" name="totalCost" value="<%= totalPrice %>">
        <button type="submit">Proceed to Payment</button>
    </form>
</div>
</body>
</html>
