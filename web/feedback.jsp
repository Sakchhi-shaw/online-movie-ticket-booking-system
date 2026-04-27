<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Feedback Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            animation: fadeIn 0.8s ease-in-out;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        .form-group {
            margin-bottom: 15px;
        }
           label {
    font-weight: bold;
    color: #444;
    display: block;
    margin-bottom: 6px;
}
        input[type="text"], textarea, select {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .rating input {
            margin-right: 5px;
        }
        .btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            width: 100%;
        }
        .btn:hover {
            background-color: #45a049;
        }

@keyframes fadeIn {
    from {opacity: 0; transform: translateY(20px);}
    to {opacity: 1; transform: translateY(0);}
}
/* Header Styling */
.header {
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(90deg, #0073e6, #4CAF50);
    padding: 15px;
    border-radius: 0 0 8px 8px;
    color: white;
    box-shadow: 0 3px 6px rgba(0,0,0,0.2);
    margin-bottom: 20px;
}

.header .logo {
    font-size: 30px;
    margin-right: 10px;
}

.header h2 {
    margin: 0;
    font-size: 24px;
    font-weight: bold;
}


    </style>
</head>
<body>
<header class="header">
    <div class="logo">📘</div>
    <h2>Online Feedback System</h2>
</header>
    <h1>User Feedback Form</h1>
    <form action="feedbackServlet" method="POST">

        <!-- Overall Satisfaction -->
        <div class="form-group track">
            <label for="satisfaction">1. Overall, how satisfied are you with the JSP application?</label>
            <select id="satisfaction" name="satisfaction">
                <option value="Satisfied">Satisfied</option>
                <option value=" Not Satisfied">Not Satisfied</option>
                <option value="Neutral">Neutral</option>
                <option value="Unsatisfied">Unsatisfied</option>
                <option value="Very Unsatisfied">Very Unsatisfied</option>
            </select>
        </div>

        <!-- Ease of Navigation -->
        <div class="form-group track">
            <label for="navigation">2. How easy was it to navigate through the application?</label>
            <select id="navigation" name="navigation">
                <option value="Very Easy">Very Easy</option>
                <option value="Easy">Easy</option>
                <option value="Neutral">Neutral</option>
                <option value="Difficult">Difficult</option>
                <option value="Very Difficult">Very Difficult</option>
            </select>
        </div>

        <!-- Performance Rating -->
        <div class="form-group track">
            <label for="performance">3. How would you rate the performance of the application?</label>
            <select id="performance" name="performance">
                <option value="Excellent">Excellent</option>
                <option value="Good">Good</option>
                <option value="Average">Average</option>
                <option value="Poor">Poor</option>
                <option value="Very Poor">Very Poor</option>
            </select>
        </div>

        <!-- Bugs/Error Encountered -->
        <div class="form-group track">
            <label for="bugs">4. Did you encounter any errors or bugs while using the application?</label><br>
            <input type="radio" name="bugs" value="Yes"> Yes
            <input type="radio" name="bugs" value="No"> No
        </div>

        <!-- Issue Description -->
        <div class="form-group " id="bugDescription">
            <label for="issue">If yes, please describe the issue:</label>
            <textarea id="issue" name="issue" rows="4"></textarea>
        </div>

        <!-- Design Intuition -->
        <div class="form-group track">
            <label for="design">5. How intuitive do you find the design of the application?</label>
            <select id="design" name="design">
                <option value="Very Intuitive">Very Intuitive</option>
                <option value="Somewhat Intuitive">Somewhat Intuitive</option>
                <option value="Neutral">Neutral</option>
                <option value="Not Very Intuitive">Not Very Intuitive</option>
                <option value="Very Confusing">Very Confusing</option>
            </select>
        </div>

        <!-- Feature Usefulness -->
        <div class="form-group track">
            <label for="features">6. How useful do you find the features of the application?</label>
            <select id="features" name="features">
                <option value="Very Useful">Very Useful</option>
                <option value="Useful">Useful</option>
                <option value="Neutral">Neutral</option>
                <option value="Not Very Useful">Not Very Useful</option>
                <option value="Not Useful at All">Not Useful at All</option>
            </select>
        </div>

        <!-- Help/Information -->
        <div class="form-group track">
            <label for="help">7. Did you find the information and help provided sufficient?</label>
            <select id="help" name="help">
                <option value="Yes">Yes</option>
                <option value="No">No</option>
            </select>
            <textarea id="helpDescription" name="helpDescription" rows="4" placeholder="What help would have been useful?"></textarea>
        </div>

        <!-- Recommendation Likelihood -->
        <div class="form-group track">
            <label for="recommendation">8. How likely are you to recommend this JSP application to others?</label>
            <select id="recommendation" name="recommendation">
                <option value="Very Likely">Very Likely</option>
                <option value="Likely">Likely</option>
                <option value="Neutral">Neutral</option>
                <option value="Unlikely">Unlikely</option>
                <option value="Very Unlikely">Very Unlikely</option>
            </select>
        </div>

        <!-- Suggestions for Improvement -->
        <div class="form-group track">
            <label for="suggestions">9. Do you have any suggestions for improving the application?</label>
            <textarea id="suggestions" name="suggestions" rows="4"></textarea>
        </div>

        <!-- Additional Comments -->
        <div class="form-group track">
            <label for="comments">10. Any other comments or feedback?</label>
            <textarea id="comments" name="comments" rows="4"></textarea>
        </div>

        <div class="form-group">
            <button type="submit" class="btn">Submit Feedback</button>
        </div>
    </form>
</div>
 <script>
// Toggle Issue field
const bugsRadios = document.querySelectorAll('input[name="bugs"]');
const bugDescription = document.getElementById('bugDescription');
bugsRadios.forEach(radio => {
  radio.addEventListener('change', () => {
    bugDescription.style.display =
      document.querySelector('input[name="bugs"]:checked').value === 'Yes'
        ? 'block'
        : 'none';
  });
});

// Toggle Help field
const helpSelect = document.getElementById('help');
const helpDescription = document.getElementById('helpDescription');
helpSelect.addEventListener('change', () => {
  helpDescription.style.display = helpSelect.value === 'No' ? 'block' : 'none';
});
</script>
</body>
</html>
