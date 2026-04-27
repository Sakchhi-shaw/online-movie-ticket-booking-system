<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
String userType = (String) session.getAttribute("userType");
if (!"USER".equals(userType)) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Available Movies</title>

   
    <link href="https://fonts.googleapis.com/css2?family=Rubik:wght@400;600&display=swap" rel="stylesheet">

    <style>
        .movie-card {
    cursor: pointer;
}
        body {
            font-family: 'Rubik', sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #1f4037, #99f2c8);
            color: #fff;
            animation: fadeIn 1.5s ease-in;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h1 {
            text-align: center;
            margin-top: 30px;
            font-size: 36px;
            text-shadow: 1px 1px 4px #000;
        }

        .movie-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            margin: 40px auto;
            max-width: 1200px;
            gap: 30px;
        }

        .movie-card {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            overflow: hidden;
            width: 300px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            backdrop-filter: blur(8px);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .movie-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 24px rgba(0,0,0,0.4);
        }

        .movie-img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .movie-details {
            padding: 20px;
        }

        .movie-title {
            font-size: 22px;
            margin-bottom: 10px;
        }

        .movie-time {
            font-size: 16px;
            color: #ffe066;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-bottom: 30px;
        }

        .back-link a {
            text-decoration: none;
            color: #fff;
            background: #ff6b6b;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: bold;
            transition: 0.3s;
        }

        .back-link a:hover {
            background: #ff4757;
        }
    </style>
</head>
<body>

    <h1>🎬 Now Showing</h1>

    <div class="movie-container">
<!--       
        <div class="movie-card">
            <img src="coolie.webp" alt="Movie Poster" class="movie-img" height="100">
            <div class="movie-details">
                <div class="movie-title">Coolie</div>
                <div class="movie-time">Showtimes: 12:30 PM, 3:45 PM, 7:00 PM</div>
            </div>
        </div>-->
<a href="Movie.jsp?movie=Coolie" style="text-decoration:none; color:inherit;">
    <div class="movie-card">
        <img src="coolie.webp" alt="Movie Poster" class="movie-img" height="100">
        <div class="movie-details">
            <div class="movie-title">Coolie</div>
            <div class="movie-time">Showtimes: 12:30 PM, 3:45 PM, 7:00 PM</div>
        </div>
    </div>
</a>

  <a href="Movie.jsp?movie=Avatar" style="text-decoration:none; color:inherit;">      
        <div class="movie-card">
            <img src="avatar.jpg" alt="Movie Poster" class="movie-img" height="100">
            <div class="movie-details">
                <div class="movie-title">Avatar</div>
                <div class="movie-time">Showtimes: 11:00 AM, 2:15 PM, 6:00 PM</div>
            </div>
        </div>
</a>

     <a href="Movie.jsp?movie=Captain America: Brave New World" style="text-decoration:none; color:inherit;">       
        <div class="movie-card">
            <img src="capatain.jpg" alt="Movie Poster" class="movie-img" height="100">
            <div class="movie-details">
                <div class="movie-title">Captain America Brave New World</div>
                <div class="movie-time">Showtimes: 1:00 PM, 4:30 PM, 8:00 PM</div>
            </div>
        </div>
</a>

  <a href="Movie.jsp?movie=Interstellar" style="text-decoration:none; color:inherit;">        
        <div class="movie-card">
            <img src="interstellar.jpg" alt="Movie Poster" class="movie-img" height="100">
            <div class="movie-details">
                <div class="movie-title">Interstellar</div>
                <div class="movie-time">Showtimes: 10:30 AM, 3:00 PM, 9:00 PM</div>
            </div>
        </div>
  </a>  

  <a href="Movie.jsp?movie=Saiyaara" style="text-decoration:none; color:inherit;">  
    <div class="movie-card">
            <img src="saiyaara.jpg" alt="Movie Poster" class="movie-img" height="100">
            <div class="movie-details">
                <div class="movie-title">Saiyaarar</div>
                <div class="movie-time">Showtimes: 10:30 AM, 3:00 PM, 9:00 PM</div>
            </div>
        </div>
      </a> 

  <a href="Movie.jsp?movie=The Dark Knight" style="text-decoration:none; color:inherit;">  
    <div class="movie-card">
            <img src="the dark knight.jpg" alt="Movie Poster" class="movie-img" height="100">
            <div class="movie-details">
                <div class="movie-title">The Dark Knight</div>
                <div class="movie-time">Showtimes: 10:30 AM, 3:00 PM, 9:00 PM</div>
            </div>
        </div>
  </a> 

  <a href="Movie.jsp?movie=Theraan" style="text-decoration:none; color:inherit;">  
    <div class="movie-card">
            <img src="theran.jpg" alt="Movie Poster" class="movie-img" height="100">
            <div class="movie-details">
                <div class="movie-title">Theran</div>
                <div class="movie-time">Showtimes: 10:30 AM, 3:00 PM, 9:00 PM</div>
            </div>
        </div>
  </a>

  <a href="Movie.jsp?movie=Thor" style="text-decoration:none; color:inherit;"> 
    <div class="movie-card">
            <img src="thor.jpg" alt="Movie Poster" class="movie-img" height="100">
            <div class="movie-details">
                <div class="movie-title">Thor</div>
                <div class="movie-time">Showtimes: 10:30 AM, 3:00 PM, 9:00 PM</div>
            </div>
        </div>
  </a>

  <a href="Movie.jsp?movie=KGF" style="text-decoration:none; color:inherit;"> 
    <div class="movie-card">
            <img src="kgf.jpg" alt="Movie Poster" class="movie-img" height="100">
            <div class="movie-details">
                <div class="movie-title">KGF</div>
                <div class="movie-time">Showtimes: 10:30 AM, 3:00 PM, 9:00 PM</div>
            </div>
        </div>
       </a>

    </div>
 
    <div class="back-link">
        <a href="login.html">⬅ Back to Home</a>
    </div>

</body>
</html>
