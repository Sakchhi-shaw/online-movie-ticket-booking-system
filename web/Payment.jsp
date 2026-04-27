<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String movie = request.getParameter("movie");
    String seats = request.getParameter("seats");
    String hall = request.getParameter("hall");
    String time = request.getParameter("time");
    String totalCost = request.getParameter("totalCost");
    String price = request.getParameter("price"); // price per ticket if sent
%>
<!DOCTYPE html>
<html>
<head>
    <title>Payment Page</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #283e51, #485563);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }
        .payment-container {
            background: #fff;
            padding: 30px;
            border-radius: 15px;
            width: 450px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            animation: fadeIn 1s ease-in-out;
            position: relative;
        }
        h2 { text-align: center; color: #2c3e50; margin-bottom: 20px; }
        .summary {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .summary p { margin: 5px 0; font-size: 14px; }
        label { font-weight: bold; font-size: 14px; }
        input {
            width: 100%; padding: 10px; margin: 8px 0;
            border-radius: 8px; border: 1px solid #ccc;
        }
        input[type="submit"] {
            background: #27ae60; color: white; font-weight: bold;
            cursor: pointer; border: none; transition: 0.3s;
        }
        input[type="submit"]:hover { background: #219150; }
        .secure { text-align: center; font-size: 12px; color: gray; margin-top: 10px; }
        .secure span { color: green; }

        /* Loader styles */
        .loader {
            display: none; /* Hidden by default */
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.6);
            justify-content: center;
            align-items: center;
            border-radius: 15px;
            color: white;
            font-size: 18px;
            flex-direction: column;
            z-index: 100;
        }
        .spinner {
            border: 4px solid #f3f3f3;
            border-top: 4px solid #27ae60;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            animation: spin 1s linear infinite;
            margin-bottom: 10px;
        }
        @keyframes fadeIn { from {opacity:0; transform:scale(0.9);} to {opacity:1; transform:scale(1);} }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
    </style>
</head>
<body>
    <div class="payment-container">
        <h2>Complete Your Payment</h2>

        <!-- Booking Summary -->
        <div class="summary">
            <p><b>Movie:</b> <%= movie %></p>
            <p><b>Seats:</b> <%= seats %></p>
            <p><b>Hall:</b> <%= hall %></p>
            <p><b>Time:</b> <%= time %></p>
            <p><b>Total Cost:</b> ₹<%= totalCost %></p>
        </div>

        <!-- Payment Form -->
        <form id="paymentForm" action="ConfirmPayment.jsp" method="post">
            <label>Cardholder Name</label>
            <input type="text" name="cardName" required>

            <label>Card Number</label>
            <input type="text" name="cardNumber" maxlength="16" placeholder="1234 5678 9012 3456" required>

            <label>Expiry Date</label>
            <input type="text" name="expiry" placeholder="MM/YY" required>

            <label>CVV</label>
            <input type="password" name="cvv" maxlength="3" required>

            <!-- Hidden booking details -->
            <input type="hidden" name="movie" value="<%= movie %>">
            <input type="hidden" name="seats" value="<%= seats %>">
            <input type="hidden" name="hall" value="<%= hall %>">
            <input type="hidden" name="time" value="<%= time %>">
            <input type="hidden" name="price" value="<%= price %>">
            <input type="hidden" name="totalCost" value="<%= totalCost %>">

            <input type="submit" value="Pay ₹<%= totalCost %>">
        </form>

        <div class="secure">
            <span>🔒</span> Your payment is secure & encrypted
        </div>

        <!-- Loader -->
        <div class="loader" id="loader">
            <div class="spinner"></div>
            Processing your payment...
        </div>
    </div>

    <script>
        // Show loader only on form submit
        document.getElementById('paymentForm').addEventListener('submit', function(e) {
            e.preventDefault(); // stop immediate submission
            document.getElementById('loader').style.display = 'flex';
            const form = this;
            setTimeout(() => {
                form.submit(); // submit after 2 seconds
            }, 2000);
        });
    </script>
</body>
</html>
