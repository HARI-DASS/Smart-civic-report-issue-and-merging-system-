<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CivicPulse | Login</title>

<style>

/* ===============================
   RESET
================================ */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* ===============================
   BODY - NAVY BLUE BACKGROUND
================================ */
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: #0f172a;   /* Navy Blue */
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    height: 100vh;
}

/* ===============================
   TITLE
================================ */
h2 {
    color: #ffffff;
    font-size: 2rem;
    margin-bottom: 30px;
}

/* ===============================
   LOGIN / SIGNUP CARD
================================ */
#signin, #signup {
    background: #ffffff;   /* White box */
    width: 380px;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.35);
    transition: 0.3s ease;
}

#signin:hover, #signup:hover {
    transform: translateY(-4px);
}

h3 {
    color: #1f2937;
    margin-bottom: 20px;
}

/* ===============================
   INPUT FIELDS
================================ */
input[type="text"],
input[type="email"],
input[type="password"],
input[type="date"] {
    width: 100%;
    padding: 10px 12px;
    margin: 8px 0;
    border-radius: 6px;
    border: 1px solid #d1d5db;
    outline: none;
    transition: 0.3s;
    font-size: 0.95rem;
}

input:focus {
    border-color: #2563eb;
    box-shadow: 0 0 6px rgba(37,99,235,0.3);
}

/* ===============================
   RADIO BUTTONS
================================ */
label {
    margin-right: 10px;
    font-size: 0.9rem;
    color: #374151;
}

/* ===============================
   PRIMARY BUTTON
================================ */
button {
    width: 100%;
    padding: 10px;
    margin-top: 12px;
    border: none;
    border-radius: 8px;
    background: linear-gradient(135deg, #2563eb, #1e40af);
    color: #ffffff;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 14px rgba(0,0,0,0.3);
}

/* Secondary toggle button */
#signin > button,
#signup > button {
    background: #1f2937;
}

#signin > button:hover,
#signup > button:hover {
    background: #111827;
}

/* ===============================
   ERROR MESSAGE
================================ */
p[style*="color:red"] {
    background: #fee2e2;
    padding: 8px;
    border-radius: 6px;
    margin-bottom: 10px;
}

/* ===============================
   RESPONSIVE
================================ */
@media (max-width: 500px) {
    #signin, #signup {
        width: 90%;
    }
}

</style>

<script>
function showSignup() {
    document.getElementById("signin").style.display = "none";
    document.getElementById("signup").style.display = "block";
}

function showSignin() {
    document.getElementById("signup").style.display = "none";
    document.getElementById("signin").style.display = "block";
}

function validatePassword() {
    var pwd = document.getElementById("password").value;
    var cpwd = document.getElementById("confirmPassword").value;

    if (pwd !== cpwd) {
        alert("Passwords do not match!");
        return false;
    }
    return true;
}
</script>

</head>
<body>

<h2>CivicPulse</h2>

<!-- SIGN IN -->
<!-- SIGN IN -->
<div id="signin" align="center">
    <h3>Citizen Sign In</h3>

    <% String error = (String) request.getAttribute("errorMsg"); %>
    <% if (error != null) { %>
        <p style="color:red; font-weight:bold;"><%= error %></p>
    <% } %>

    <form action="LoginServlet" method="post">
        <p>
            <input type="email" name="email" placeholder="Email" required>
        </p>
        <p>
            <input type="password" name="password" placeholder="Password" required>
        </p>
        <p>
            <button type="submit">Sign In</button>
        </p>
    </form>

    <button onclick="showSignup()">Create New Account</button>
    <br><br>
    <!-- Back to Home Button -->
    <button onclick="window.location.href='index.jsp'" style="background:#2563eb; color:white; padding:8px 16px; border:none; border-radius:6px; cursor:pointer;">
        ← Back to Home
    </button>
</div>

<!-- SIGN UP -->
<div id="signup" align="center" style="display:none;">
    <h3>Citizen Sign Up</h3>

    <form action="RegisterServlet" method="post" onsubmit="return validatePassword();">
        <p>
            <input type="text" name="name" placeholder="Full Name" required>
        </p>
        <p>
            <input type="email" name="email" placeholder="Email" required>
        </p>
        <p>
            <input type="password" id="password" name="password" placeholder="Password" required>
        </p>
        <p>
            <input type="password" id="confirmPassword" placeholder="Re-enter Password" required>
        </p>
        <p>
            <input type="date" name="dob" required>
        </p>
        <p>
            <input type="text" name="mobile" placeholder="Mobile Number" required>
        </p>
        <p>
            Gender:
            <label><input type="radio" name="gender" value="Male" required> Male</label>
            <label><input type="radio" name="gender" value="Female"> Female</label>
            <label><input type="radio" name="gender" value="Other"> Other</label>
        </p>
        <p>
            <button type="submit">Sign Up</button>
        </p>
    </form>

    <button onclick="showSignin()">Already have an account</button>
    <br><br>
    <!-- Back to Home Button -->
    <button onclick="window.location.href='index.jsp'" style="background:#2563eb; color:white; padding:8px 16px; border:none; border-radius:6px; cursor:pointer;">
        ← Back to Home
    </button>
</div>

</body>
</html>