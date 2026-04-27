<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Dashboard</title>
         <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7f9;
            margin: 0;
            padding: 0;
        }
        header {
            background: linear-gradient(90deg, #2c3e50, #34495e);
            color: white;
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }
        header .title {
            font-size: 24px;
            font-weight: bold;
            letter-spacing: 1px;
        }
        header .user-info {
            font-size: 16px;
            opacity: 0.9;
        }
        
        .container {
            margin: 40px auto;
            width: 80%;
            max-width: 700px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }
        .card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            padding: 30px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 18px;
        }
                nav {
            display: flex;
            gap: 25px;
        }
        nav a {
            color: white;
            text-decoration: none;
            font-size: 16px;
            transition: color 0.3s ease;
        }
        nav a:hover {
            color: #1abc9c;
        }
        th, td {
            padding: 15px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #3498db;
            color: white;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        .total { color: #2c3e50; font-weight: bold; }
        .satisfied { color: green; font-weight: bold; }
        .unsatisfied { color: red; font-weight: bold; }
         #piechart { width: 100%; height: 400px; margin-top: 30px; }
    </style>
    </head>
    <body>
     <header>
     <nav>
            <a href="login.html">Home</a>
            <a href="Logout.jsp">Logout</a>
        </nav>
        <div class="title">Admin Dashboard - Online Feedback System</div>
        <div class="user-info">Welcome, Admin</div>
    </header>
        <div class="container">
        <div class="card">
        <%
            int total = 0, satisfied = 0, unsatisfied = 0;

            try {
             Class.forName("oracle.jdbc.driver.OracleDriver");//to get oracle driver
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","your-username","your-password");
                  
            Statement stmt=con.createStatement();

                
                ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM t55");
                if (rs.next()) total = rs.getInt(1);

               
                rs = stmt.executeQuery("SELECT COUNT(*) FROM t55 WHERE satisfy='Satisfied'");
                if (rs.next()) satisfied = rs.getInt(1);

                
                rs = stmt.executeQuery("SELECT COUNT(*) FROM t55 WHERE satisfy='Not Satisfied'");
                if (rs.next()) unsatisfied = rs.getInt(1);

                con.close();
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
       
        %>
<h2>Feedback Summary</h2>
            <table>
                <tr>
                    <th>Total Feedbacks</th>
                    <th>Satisfied</th>
                    <th>Not Satisfied</th>
                </tr>
                <tr>
                    <td class="total"><%= total %></td>
                    <td class="satisfied"><%= satisfied %></td>
                    <td class="unsatisfied"><%= unsatisfied %></td>
                </tr>
            </table>
                  <div id="piechart"></div>
            <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
<script type="text/javascript">
  google.charts.load('current', {'packages':['corechart']});
  google.charts.setOnLoadCallback(drawChart);

  function drawChart() {
    var data = google.visualization.arrayToDataTable([
      ['Feedback', 'Count'],
      ['Satisfied', <%= satisfied %>],
      ['Not Satisfied', <%= unsatisfied %>]
    ]);

    var options = {
      title: 'Feedback Distribution',
      pieHole: 0.5,                  // Donut style
      is3D: true,                    // Slight 3D effect
      colors: ['#4CAF50', '#F44336'], // Professional green & red
      chartArea: { left:20, top:40, width:'80%', height:'70%' },
      legend: { position: 'right', textStyle: {fontSize: 14} },
      pieSliceText: 'percentage',    // Show % on slices
      pieSliceTextStyle: { fontSize: 14, bold: true }
    };

    var chart = new google.visualization.PieChart(document.getElementById('piechart'));
    chart.draw(data, options);
  }
</script>
        </div>
</div>
    </body>
</html>
