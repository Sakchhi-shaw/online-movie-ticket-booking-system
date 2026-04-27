<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userType = (String) session.getAttribute("userType");
    if (userType == null) userType = "NEW";
    String selectedMovie = request.getParameter("movie");
    if (selectedMovie == null) selectedMovie = "";
%>
<!DOCTYPE html>
<html>
<head>
    <title>Movie Ticket Booking</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap');

        body {
            font-family:'Poppins',sans-serif; margin:0;
            display:flex; justify-content:center; align-items:center; height:100vh; color:#fff;
        }

        .bg-slideshow {
            position:fixed; top:0; left:0; width:100%; height:100%; z-index:0; overflow:hidden;
        }
        .bg-slideshow img {
            position:absolute; top:0; left:0; width:100%; height:100%; object-fit:cover; opacity:0;
            transition:opacity 1s ease-in-out;
        }
        .bg-slideshow img.active { opacity:1; }

        .container {
            position:relative; z-index:10; background:rgba(0,0,0,0.6); backdrop-filter:blur(10px);
            padding:30px; border-radius:20px; width:460px;
        }

        h2 { text-align:center; margin-bottom:20px; }
        label { font-weight:bold; display:block; margin:10px 0 5px; }
        select, input[type="number"], input[type="hidden"] {
            width:100%; padding:10px; margin-bottom:15px; border:none; border-radius:10px; outline:none;
        }
        input[type="submit"] {
            width:100%; padding:12px; background:#ff6b6b; border:none; border-radius:25px;
            font-size:16px; font-weight:bold; color:white; cursor:pointer;
        }

        .seats-grid {
            display:grid; grid-template-columns:repeat(8,1fr); gap:10px; margin-bottom:15px; justify-items:center;
        }
        .seat {
            width:30px; height:30px; background-color:#ccc; border-radius:5px; text-align:center;
            line-height:30px; cursor:pointer; user-select:none; color:#000; font-weight:bold;
            transition:background-color 0.3s; position:relative;
        }
        .seat.selected { background-color:#ff6b6b; color:white; }
        .seat.occupied { background-color:#666; cursor:not-allowed; }

        .seat-price {
            position:absolute; bottom:-18px; left:50%; transform:translateX(-50%);
            font-size:10px; color:#ff6b6b;
        }

        .seat-name {
            position:absolute; top:-25px; left:50%; transform:translateX(-50%);
            font-size:12px; font-weight:bold; color:#ff0; display:none;
            animation: flash 0.5s infinite alternate; pointer-events:none;
        }
        .seat:hover .seat-name {
            display:block; animation: flash 0.7s infinite alternate;
            color:#ffff00; text-shadow:0 0 8px #ffff00, 0 0 16px #ff0, 0 0 24px #ff0;
        }

        @keyframes flash {
            0% { opacity:0.2; }
            50% { opacity:1; color:#ff0; text-shadow:0 0 12px #ff0,0 0 24px #ff0,0 0 36px #ff0; }
            100% { opacity:0.2; }
        }

        #seatCount { text-align:right; font-size:14px; color:#ddd; }
        #seatError { color:#ff6b6b; font-weight:bold; margin-bottom:10px; display:none; }

        @media (max-width:600px) {
            .container { width:90%; padding:20px; }
            .seat { width:25px; height:25px; font-size:12px; line-height:25px; }
        }
    </style>
</head>
<body>
<div class="bg-slideshow">
    <img src="image1.jpg" class="active">
    <img src="image2.jpg">
    <img src="image4.jpg">
    <img src="image5.webp">
    <img src="image6.webp">
</div>

<div class="container">
    <h2>🎬 Book Your Movie Ticket</h2>
    <form action="checkout.jsp" method="post" onsubmit="return validateSeatSelection();">
        <label for="movie">Choose Movie:</label>
<!--        <select name="movie" id="movie" required>
            <option value="">-- Select Movie --</option>
            <option value="Inception">Inception</option>
            <option value="Interstellar">Interstellar</option>
            <option value="The Dark Knight">The Dark Knight</option>
            <option value="Avatar">Avatar</option>
            <option value="Thor">Thor</option>
            <option value="Captain America: Brave New World">Captain America: Brave New World</option>
            <option value="KGF">KGF</option>
            <option value="Coolie">Coolie</option>
            <option value="Saiyaara">Saiyaara</option>
            <option value="Theraan">Theraan</option>
        </select>-->
<select name="movie" id="movie" required>
    <option value="">-- Select Movie --</option>

    <option value="Inception" <%= "Inception".equals(selectedMovie) ? "selected" : "" %>>Inception</option>
    <option value="Interstellar" <%= "Interstellar".equals(selectedMovie) ? "selected" : "" %>>Interstellar</option>
    <option value="The Dark Knight" <%= "The Dark Knight".equals(selectedMovie) ? "selected" : "" %>>The Dark Knight</option>
    <option value="Avatar" <%= "Avatar".equals(selectedMovie) ? "selected" : "" %>>Avatar</option>
    <option value="Thor" <%= "Thor".equals(selectedMovie) ? "selected" : "" %>>Thor</option>
    <option value="Captain America: Brave New World"
        <%= "Captain America: Brave New World".equals(selectedMovie) ? "selected" : "" %>>
        Captain America: Brave New World
    </option>
    <option value="KGF" <%= "KGF".equals(selectedMovie) ? "selected" : "" %>>KGF</option>
    <option value="Coolie" <%= "Coolie".equals(selectedMovie) ? "selected" : "" %>>Coolie</option>
    <option value="Saiyaara" <%= "Saiyaara".equals(selectedMovie) ? "selected" : "" %>>Saiyaara</option>
    <option value="Theraan" <%= "Theraan".equals(selectedMovie) ? "selected" : "" %>>Theraan</option>
</select>


        <label for="seats">Number of Seats:</label>
        <input type="number" name="seats" id="seats" min="1" max="100" required>

        <label for="hall">Cinema Hall:</label>
        <select name="hall" id="hall" required></select>

        <label for="time">Show Timing:</label>
        <select name="time" id="time" required></select>

        <label>Select Seats:</label>
        <div id="seatError">Please select exactly the number of seats you specified above.</div>
        <div class="seats-grid" id="seatsGrid"></div>
        <p id="seatCount">Selected: 0 | Total: ₹0</p>
        <input type="hidden" name="selectedSeats" id="selectedSeats" required>
        <input type="hidden" name="totalPrice" id="totalPrice" required>

        <input type="submit" value="Book Now">
    </form>
</div>

<script>
const ads = document.querySelectorAll(".bg-slideshow img");
let currentAd=0;
setInterval(()=>{
    ads[currentAd].classList.remove("active");
    currentAd=(currentAd+1)%ads.length;
    ads[currentAd].classList.add("active");
},3000);

const movieTimings = {
    "Inception":["10:00 AM","1:00 PM"],
    "Interstellar":["1:00 PM","4:00 PM"],
    "The Dark Knight":["4:00 PM","7:00 PM"],
    "Avatar":["10:00 AM","7:00 PM"],
    "Thor":["9:00 AM","12:00 PM","6:00 PM"],
    "Captain America: Brave New World":["11:00 AM","2:00 PM","5:00 PM"],
    "KGF":["3:00 PM","6:00 PM","9:00 PM"],
    "Coolie":["12:00 PM","4:00 PM"],
    "Saiyaara":["1:30 PM","5:30 PM"],
    "Theraan":["11:00 AM","3:00 PM"]
};

const movieHalls = {
    "Inception":["PVR Inox","Cine Cosmos"],
    "Interstellar":["PVR Inox","Manoj Cinema Hall"],
    "The Dark Knight":["Cine Cosmos","Manoj Cinema Hall"],
    "Avatar":["PVR Inox"],
    "Thor":["Manoj Cinema Hall","Cine Cosmos"],
    "Captain America: Brave New World":["PVR Inox","Cine Cosmos"],
    "KGF":["Cine Cosmos","Manoj Cinema Hall"],
    "Coolie":["Manoj Cinema Hall"],
    "Saiyaara":["PVR Inox","Cine Cosmos","Manoj Cinema Hall"],
    "Theraan":["PVR Inox"]
};

const movieSelect=document.getElementById("movie");
const hallSelect=document.getElementById("hall");
const timeSelect=document.getElementById("time");
const seatsInput=document.getElementById("seats");
const seatsGrid=document.getElementById("seatsGrid");
const selectedSeatsInput=document.getElementById("selectedSeats");
const totalPriceInput=document.getElementById("totalPrice");
const seatCountDisplay=document.getElementById("seatCount");
const seatError=document.getElementById("seatError");

const seatLetters=["A","B","C","D","E"];
const seatsPerRow=8;
const seatPrices=[300,259,210,150,100];

// Populate hall and timing when movie changes
movieSelect.addEventListener("change", ()=>{
    populateCinemaHalls(movieSelect.value);
    populateShowTimings(movieSelect.value);
});

// Call resetSeats when hall, time or seat count changes
hallSelect.addEventListener("change", resetSeats);
timeSelect.addEventListener("change", resetSeats);
seatsInput.addEventListener("input", resetSeats);

function populateCinemaHalls(movie){
    hallSelect.innerHTML="<option value=''>-- Select Cinema Hall --</option>";
    (movieHalls[movie]||[]).forEach(hall=>{
        const opt=document.createElement("option");
        opt.value=hall;
        opt.textContent=hall;
        hallSelect.appendChild(opt);
    });
}

function populateShowTimings(movie){
    timeSelect.innerHTML="<option value=''>-- Select Timing --</option>";
    (movieTimings[movie]||[]).forEach(time=>{
        const opt=document.createElement("option");
        opt.value=time;
        opt.textContent=time;
        timeSelect.appendChild(opt);
    });
}

function resetSeats(){
    seatsGrid.innerHTML = "";
    selectedSeatsInput.value = "";
    totalPriceInput.value = "0";
    seatCountDisplay.textContent = "Selected: 0 | Total: ₹0";
    seatError.style.display = "none";

    const movie = movieSelect.value;
    const hall = hallSelect.value;
    const time = timeSelect.value;
    const numSeats = parseInt(seatsInput.value);

    if (!movie || !numSeats || numSeats < 1) return; // wait for movie & seats
    if (!hall || !time) return; // wait for hall & time

    for(let row=0; row<seatLetters.length; row++){
        for(let col=1; col<=seatsPerRow; col++){
            const seatId = seatLetters[row]+col;
            const seat = document.createElement("div");
            seat.classList.add("seat");
            seat.textContent = col;
            seat.dataset.seatId = seatId;
            seat.dataset.price = seatPrices[row];

            const seatName=document.createElement("div");
            seatName.classList.add("seat-name");
            seatName.textContent=seatId;
            seat.appendChild(seatName);

            const priceTag=document.createElement("div");
            priceTag.classList.add("seat-price");
            priceTag.textContent="₹"+seatPrices[row];
            seat.appendChild(priceTag);

            seat.addEventListener("click", ()=>{
                if(seat.classList.contains("selected")){
                    seat.classList.remove("selected");
                    updateSelectedSeats();
                }else{
                    const selected=document.querySelectorAll(".seat.selected");
                    if(selected.length>=numSeats){
                        alert(`You can only select ${numSeats} seats.`);
                        return;
                    }
                    seat.classList.add("selected");
                    updateSelectedSeats();
                }
            });

            seatsGrid.appendChild(seat);
        }
    }
}

function updateSelectedSeats(){
    const selected=document.querySelectorAll(".seat.selected");
    const selectedIds=Array.from(selected).map(s=>s.dataset.seatId);
    const totalPrice=Array.from(selected).reduce((sum,s)=>sum+parseInt(s.dataset.price),0);

    selectedSeatsInput.value=selectedIds.join(",");
    totalPriceInput.value=totalPrice;
    seatCountDisplay.textContent=`Selected: ${selectedIds.length} | Total: ₹${totalPrice}`;
    seatError.style.display="none";
}

function validateSeatSelection(){
    const numSeats=parseInt(seatsInput.value);
    const selected=selectedSeatsInput.value.split(",").filter(s=>s);
    if(selected.length!==numSeats){
        seatError.style.display="block";
        return false;
    }
    return true;
}
window.onload = function () {
    const movie = document.getElementById("movie").value;
    if (movie) {
        populateCinemaHalls(movie);
        populateShowTimings(movie);
    }
};
</script>
</body>
</html>
