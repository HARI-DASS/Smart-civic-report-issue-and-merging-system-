<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CivicPulse | Admin Portal</title>
<style>
body { font-family: 'Segoe UI', sans-serif; background:#fffdf2; color:#000; text-align:center; margin:0;}
h2 { background:#facc15; padding:1rem; margin:0; color:#000; box-shadow:0 4px 10px rgba(0,0,0,0.1);}
#loginDiv,#registerDiv { width:380px; margin:3rem auto; background:#fff; padding:2rem; border-radius:12px; box-shadow:0 4px 12px rgba(0,0,0,0.08);}
input,select { width:100%; padding:0.75rem; margin:0.6rem 0; border-radius:6px; border:1px solid #000; background:#fff; color:#000; font-size:14px;}
button { width:100%; padding:0.75rem; margin-top:1rem; border-radius:6px; border:none; background:#facc15; color:#000; font-weight:bold; cursor:pointer; transition:0.3s;}
button:hover { background:#fcd34d;}
a { color:#000; font-weight:500; text-decoration:none;}
a:hover { text-decoration:underline;}
p[style*="color:red"] { color:#ef4444 !important; font-weight:500;}
p[style*="color:green"] { color:#10b981 !important; font-weight:500;}
</style>
<script>
function showRegister(){ document.getElementById("loginDiv").style.display="none"; document.getElementById("registerDiv").style.display="block";}
function showLogin(){ document.getElementById("registerDiv").style.display="none"; document.getElementById("loginDiv").style.display="block";}
function validatePassword(){ var pwd=document.getElementById("regPassword").value; var cpwd=document.getElementById("regConfirmPassword").value; if(pwd!==cpwd){ alert("Passwords do not match!"); return false;} return true;}
</script>
</head>
<body>

<h2>CivicPulse Admin Portal</h2>

<%
String error=request.getParameter("error");
String success=request.getParameter("success");
if("invalid".equals(error)){ %>
<p style="color:red;">Invalid Email or Password!</p>
<% } else if("2".equals(error)){ %>
<p style="color:red;">Passwords do not match!</p>
<% } else if("3".equals(error)){ %>
<p style="color:red;">Email already exists or database error!</p>
<% } else if("1".equals(success)){ %>
<p style="color:green;">Admin registered successfully! You can login now.</p>
<% } %>

<!-- LOGIN FORM -->
<div id="loginDiv">
<h3>Admin Login</h3>
<form action="AdminLoginServlet" method="post">
    <p><input type="email" name="email" placeholder="Email" required></p>
    <p><input type="password" name="password" placeholder="Password" required></p>
    <p><button type="submit">Login</button></p>
</form>
<p><a href="#" onclick="showRegister()">Create New Admin Account</a></p>
</div>

<!-- REGISTER FORM -->
<div id="registerDiv" style="display:none;">
<h3>Admin Registration</h3>
<form action="AdminRegisterServlet" method="post" onsubmit="return validatePassword();">
    <p><input type="text" name="fullName" placeholder="Full Name" required></p>
    <p><input type="email" name="email" placeholder="Email" required></p>
    <p><input type="text" name="mobile" placeholder="Mobile Number"></p>
    <p>
        <select name="department" required>
            <option value="">Select Department</option>
            <option>Road</option>
            <option>Water</option>
            <option>Electricity</option>
        </select>
    </p>
    <p><input type="text" name="district" placeholder="Office District" required></p>
    <p><input type="password" id="regPassword" name="password" placeholder="Password" required></p>
    <p><input type="password" id="regConfirmPassword" name="confirmPassword" placeholder="Re-enter Password" required></p>
    <p><button type="submit">Register</button></p>
</form>
<p><a href="#" onclick="showLogin()">Back to Login</a></p>
</div>

</body>
</html>
