<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<%@ page import="util.DBConnection"%>

<%
    // Prevent caching
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate"); 
    response.setHeader("Pragma","no-cache"); 
    response.setDateHeader("Expires", 0); 

    String userName = (String) session.getAttribute("userName");
    Integer userId = (Integer) session.getAttribute("userId");

    if (userName == null || userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CivicPulse | Citizen Dashboard</title>

<style>
/* ===============================
   MODERN DASHBOARD STYLING
================================ */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f5f6fa;
    color: #1f2937;
    line-height: 1.6;
}

/* Header */
header {
    background: linear-gradient(135deg, #2563eb, #1e40af);
    color: #fff;
    padding: 15px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    border-bottom-left-radius: 8px;
    border-bottom-right-radius: 8px;
}

header h3 {
    font-size: 1.5rem;
    letter-spacing: 0.5px;
}

header button {
    background: rgba(255,255,255,0.2);
    border: none;
    padding: 8px 18px;
    color: #fff;
    border-radius: 5px;
    cursor: pointer;
    letter-spacing: 0.5px;
    transition: 0.2s ease;
}

header button:hover {
    background: rgba(255,255,255,0.35);
}

/* Sidebar */
.sidebar {
    width: 220px;
    background: #1f2937;
    height: 100vh;
    padding-top: 20px;
    float: left;
    box-shadow: 2px 0 8px rgba(0,0,0,0.1);
}

.sidebar a {
    display: block;
    color: #fff;
    padding: 14px 20px;
    text-decoration: none;
    margin-bottom: 5px;
    border-radius: 6px;
    letter-spacing: 0.5px;
    transition: all 0.3s ease;
}

.sidebar a:hover {
    background: #374151;
    transform: translateX(3px);
}

/* Content */
.content {
    margin-left: 220px;
    padding: 30px 40px;
}

/* Cards */
.card {
    background: #fff;
    padding: 25px 30px;
    margin-bottom: 25px;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.06);
}

/* Sections */
.section {
    display: none;
}

/* Headings */
h3 {
    font-size: 1.7rem;
    letter-spacing: 0.5px;
    margin-bottom: 20px;
}

h4 {
    font-size: 1.2rem;
    letter-spacing: 0.5px;
    margin-bottom: 12px;
}

/* Paragraphs and labels */
p {
    line-height: 1.7;
    letter-spacing: 0.3px;
    margin-bottom: 10px;
}

p b {
    display: inline-block;
    min-width: 120px; /* aligns labels */
    letter-spacing: 0.5px;
}

/* Buttons */
.btn {
    background: #2563eb;
    color: #fff;
    padding: 12px 22px;
    border: none;
    cursor: pointer;
    border-radius: 6px;
    letter-spacing: 0.5px;
    font-weight: 500;
    transition: all 0.2s ease;
}

.btn:hover {
    opacity: 0.9;
    transform: translateY(-1px);
}

/* Inputs, textarea, select */
input, textarea, select {
    width: 100%;
    padding: 12px;
    margin: 8px 0 15px 0;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 1rem;
    outline: none;
    transition: border 0.2s ease;
}

input:focus, textarea:focus, select:focus {
    border-color: #2563eb;
}

/* Images */
img {
    margin-top: 12px;
    margin-bottom: 12px;
    border-radius: 8px;
    max-width: 100%;
    box-shadow: 0 4px 14px rgba(0,0,0,0.08);
}

/* Issue boxes for Track / Community Feed */
.issue-box {
    border: 1px solid #ddd;
    padding: 22px;
    margin-bottom: 22px;
    border-radius: 10px;
    background: #fafafa;
    transition: all 0.2s ease;
}

.issue-box:hover {
    box-shadow: 0 6px 18px rgba(0,0,0,0.08);
}

.issue-box h4 {
    margin-bottom: 12px;
}

.issue-box p {
    margin-bottom: 10px;
}

/* Responsive */
@media (max-width: 768px) {
    .sidebar {
        width: 100%;
        height: auto;
        float: none;
    }
    .content {
        margin-left: 0;
        padding: 20px;
    }
    header {
        flex-direction: column;
        gap: 10px;
        padding: 15px 20px;
    }
}
</style>

<script>
// 🔹 Section Switcher
function showSection(id) {
    let sections = document.getElementsByClassName("section");
    for (let i = 0; i < sections.length; i++) sections[i].style.display = "none";
    let activeSection = document.getElementById(id);
    if (activeSection) activeSection.style.display = "block";
}

// 🔹 Default section on page load
document.addEventListener("DOMContentLoaded", function () {
    const params = new URLSearchParams(window.location.search);
    if (params.has("success") || params.has("error")) showSection("community");
    else showSection("community");
});

// 🔹 Get Location
function getLocation() {
    if (!navigator.geolocation) { alert("Geolocation not supported."); return; }
    document.getElementById("locationDisplay").innerHTML = "Detecting location...";

    navigator.geolocation.getCurrentPosition(
        function(pos) {
            let lat = pos.coords.latitude;
            let lon = pos.coords.longitude;

            document.getElementById("latitude").value = lat;
            document.getElementById("longitude").value = lon;

            fetch("https://nominatim.openstreetmap.org/reverse?format=json&lat=" + lat + "&lon=" + lon + "&addressdetails=1")
            .then(r => r.json())
            .then(data => {
                let addr = data.address || {};
                let place = addr.city||addr.town||addr.village||addr.suburb||addr.hamlet||"";
                let district = addr.county||addr.state_district||"";
                let state = addr.state||"";
                let pincode = addr.postcode||"";

                document.getElementById("place").value = place;
                document.getElementById("district").value = district;
                document.getElementById("state").value = state;
                document.getElementById("pincode").value = pincode;

                document.getElementById("locationDisplay").innerHTML =
                    "Location: " + (place||"N/A") + ", " + (district||"N/A") + ", " + (state||"N/A") + " - " + (pincode||"N/A");
            })
            .catch(e => {
                document.getElementById("locationDisplay").innerHTML = "Location detected but address not found.";
            });
        },
        function(err) { alert("Please allow location access."); }
    );
    document.addEventListener("DOMContentLoaded", function () {
        let lastSection = localStorage.getItem("lastSection");
        const params = new URLSearchParams(window.location.search);

        if (params.has("success") || params.has("error")) {
            showSection("report");
            localStorage.setItem("lastSection", "report");
        } else if (lastSection) {
            showSection(lastSection);
        } else {
            showSection("profile"); // default
        }
    });

    // Update lastSection whenever user clicks sidebar
    function showSection(id) {
        let sections = document.getElementsByClassName("section");
        for (let i = 0; i < sections.length; i++) sections[i].style.display = "none";
        let activeSection = document.getElementById(id);
        if (activeSection) activeSection.style.display = "block";

        localStorage.setItem("lastSection", id); // remember last visited
    }

    
}
</script>
</head>

<body>
<header>
    <h3>Welcome, <%=userName%></h3>
    <form action="index.jsp" method="post">
        <button type="submit" >Logout</button>
    </form>
</header>

<div class="sidebar">
    <a href="#" onclick="showSection('profile')">👤 Profile</a>
    <a href="#" onclick="showSection('report')">📝 Report Issue</a>
    <a href="#" onclick="showSection('track')">🔍 Track My Issues</a>
    <a href="#" onclick="showSection('community')">🌍 Community Feed</a>
</div>

<div class="content">

<!-- 🔹 Profile -->
<div id="profile" class="card section">
    <h3>My Profile</h3>
    <p><b>Name:</b> <%=userName%></p>
    <p><b>Email:</b> <%=session.getAttribute("email")%></p>
    <p><b>Mobile:</b> <%=session.getAttribute("mobile")%></p>
</div>

<!-- 🔹 Report Issue -->
<div id="report" class="card section">
    <h3>Report an Issue</h3>
    <% if (request.getParameter("success") != null) { %>
        <p style="color: green;">Issue submitted successfully!</p>
    <% } %>

    <form action="ReportIssueServlet" method="post" enctype="multipart/form-data">
        <input type="text" name="title" placeholder="Issue Title" required>
        <select name="category" required>
            <option value="">Select Category</option>
            <option value="Road">Road</option>
            <option value="Water">Water</option>
            <option value="Electricity">Electricity</option>
            <option value="Sanitation">Sanitation</option>
            <option value="Other">Other</option>
        </select>
        <textarea name="description" placeholder="Describe the issue" required></textarea>
        <button type="button" onclick="getLocation()" class="btn">📍 Get My Location</button>
        <p id="locationDisplay" style="color: green;"></p>
        <input type="hidden" name="latitude" id="latitude" required>
        <input type="hidden" name="longitude" id="longitude" required>
        <input type="hidden" name="place" id="place">
        <input type="hidden" name="district" id="district">
        <input type="hidden" name="state" id="state">
        <input type="hidden" name="pincode" id="pincode">
        <input type="file" name="issueImage" accept="image/*"><br><br>
        <button type="submit" class="btn">Submit Issue</button>
    </form>
</div>

<!-- 🔹 Track My Issues -->
<div id="track" class="card section">
    <h3>Track My Issues</h3>
    <%
    try (Connection con = DBConnection.getConnection()) {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM issues WHERE user_id=? ORDER BY created_at DESC");
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        boolean hasIssues = false;
        while (rs.next()) {
            hasIssues = true;
    %>
    <div class="issue-box">
        <h4><%=rs.getString("title")%> <small>category: (<%=rs.getString("category")%>)</small></h4>
        <p><b>Status:</b> <span style="color:<%=rs.getString("status").equalsIgnoreCase("Pending") ? "red" : "green"%>;"><%=rs.getString("status")%></span></p>
        <p><b>Date:</b> <%=new java.text.SimpleDateFormat("dd-MM-yyyy hh:mm a").format(rs.getTimestamp("created_at"))%></p>
        <p><b>Location:</b> <%=rs.getString("place")%>, <%=rs.getString("district")%>, <%=rs.getString("state")%> - <%=rs.getString("pincode")%></p>
        <% if (rs.getString("image_name") != null && !rs.getString("image_name").isEmpty()) { %>
            <img src="ImageServlet?name=<%=rs.getString("image_name")%>" width="250">
        <% } %>
        <p><b>Description:</b> <%=rs.getString("description")%></p>
    </div>
    <% }
        if (!hasIssues) { %>
        <p>No issues reported yet.</p>
    <% } } catch (Exception e) {
        out.println("Error loading issues");
    } %>
</div>

<!-- 🔹 Community Feed -->
<div id="community" class="card section ">
    <h3>🌍 Community Feed</h3>
    <%
    try (Connection con = DBConnection.getConnection()) {
        String sql = "SELECT i.*, u.name AS reporter_name FROM issues i LEFT JOIN users u ON i.user_id=u.user_id ORDER BY i.created_at DESC";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        boolean hasIssues = false;
        while (rs.next()) {
            hasIssues = true;
    %>
    <div class="issue-box">
        <h4><%=rs.getString("title")%> <small>(<%=rs.getString("category")%>)</small></h4>
        <p><b>Reported By:</b> <%=rs.getString("reporter_name") != null ? rs.getString("reporter_name") : "Unknown"%></p>
        <p><b>Status:</b> <span style="color:<%=rs.getString("status").equalsIgnoreCase("Pending") ? "red" : "green"%>;"><%=rs.getString("status")%></span></p>
        <p><b>Date:</b> <%=new java.text.SimpleDateFormat("dd-MM-yyyy hh:mm a").format(rs.getTimestamp("created_at"))%></p>
        <p><b>Location:</b> <%=rs.getString("place")%>, <%=rs.getString("district")%>, <%=rs.getString("state")%> - <%=rs.getString("pincode")%></p>
        <% if (rs.getString("image_name") != null && !rs.getString("image_name").isEmpty()) { %>
            <img src="ImageServlet?name=<%=rs.getString("image_name")%>" width="250">
        <% } %>
        <p><b>Description:</b> <%=rs.getString("description")%></p>
    </div>
    <% } if (!hasIssues) { %>
        <p>No issues reported by the community yet.</p>
    <% } } catch (Exception e) {
        out.println("Error loading community feed");
    } %>
</div>

</div>
</body>
</html>
