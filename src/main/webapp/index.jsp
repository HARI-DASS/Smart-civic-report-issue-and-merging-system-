<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>CivicPulse | Home</title>

<style>

/* ===============================
   RESET & BASE
================================ */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: #f3f4f6;
    color: #1f2937;
    line-height: 1.6;

    padding-top: 120px; /* match approx. header height */
}

/* ===============================
   HEADER
================================ */
.header {
    background: linear-gradient(135deg, #2563eb, #1e40af);
    color: #ffffff;
    padding: 1rem 0;       /* reduce padding a bit */
    text-align: center;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);

    position: fixed;       /* STICK IT */
    top: 0;
    left: 0;
    width: 100%;
    z-index: 1000;
}

}

.header h1 {
    font-size: 2.2rem;
    font-weight: 600;
    margin-bottom: 1rem;
    letter-spacing: 1px;
}

/* ===============================
   NAVIGATION
================================ */
.nav-links {
    display: flex;
    justify-content: center;
    gap: 1rem;
    flex-wrap: wrap;
}

.nav-links a {
    background: #1f2937;
    color: #ffffff;
    text-decoration: none;
    font-weight: 500;
    padding: 0.6rem 1.5rem;
    border-radius: 8px;
    transition: all 0.3s ease;
}

.nav-links a:hover {
    background: #ffffff;
    color: #1f2937;
    transform: translateY(-3px);
    box-shadow: 0 6px 14px rgba(0,0,0,0.25);
}

/* ===============================
   HERO SECTION
================================ */
.hero {
    text-align: center;
    padding: 3rem 1rem;
    background: #ffffff;
}

.hero h2 {
    font-size: 1.8rem;
    color: #2563eb;
    margin-bottom: 1rem;
}

.hero p {
    max-width: 700px;
    margin: auto;
    color: #4b5563;
}

/* ===============================
   CONTENT SECTIONS (CARD STYLE)
================================ */
.section {
    background: #ffffff;
    max-width: 1000px;
    margin: 2rem auto;
    padding: 2rem;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    transition: all 0.3s ease;
}

.section:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.12);
}

.section h2 {
    color: #2563eb;
    margin-bottom: 1rem;
    font-weight: 600;
}

.section p {
    color: #4b5563;
    font-size: 0.98rem;
}

/* ===============================
   FOOTER
================================ */
.footer {
    text-align: center;
    padding: 2rem;
    font-size: 0.9rem;
    color: #6b7280;
    margin-top: 2rem;
}

/* ===============================
   RESPONSIVE
================================ */
@media (max-width: 768px) {

    .header h1 {
        font-size: 1.7rem;
    }

    .hero h2 {
        font-size: 1.4rem;
    }

    .section {
        margin: 1.5rem 1rem;
        padding: 1.5rem;
    }

    .nav-links a {
        padding: 0.5rem 1rem;
        font-size: 0.9rem;
    }
}

</style>
</head>
<body>

<!-- HEADER -->
<div class="header">
    <h1>CivicPulse</h1>

    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="login.jsp">Citizen Login</a>
        <a href="admin_register.jsp">Admin Login</a>
        <a href="#about">About</a>
    </div>
</div>

<!-- HERO -->
<div class="hero">
    <h2>Smart Civic Issue Reporting & Management Platform</h2>
    <p>
        CivicPulse connects citizens and municipal authorities through a
        transparent and real-time complaint management system,
        improving urban governance and accountability.
    </p>
   
</div>

<!-- WHAT IT DOES -->
<div class="section" id="services">
    <h2>What CivicPulse Does</h2>
    <p>
        Citizens can report issues like road damage, water leakage, electricity problems,
        garbage overflow and other civic complaints. Admin departments review the complaints 
        and take necessary action efficiently.
    </p>
    <ul>
        <li>Road & Traffic Issues</li>
        <li>Water Supply & Leakage Complaints</li>
        <li>Electricity & Street Lights</li>
        <li>Waste Management & Cleanliness</li>
        <li>Other Civic Issues</li>
    </ul>
</div>

<!-- HOW IT WORKS -->
<div class="section">
    <h2>How CivicPulse Works</h2>
    <p>Our platform simplifies reporting and resolution in 3 easy steps:</p>
    <ol>
        <li><strong>Report an Issue:</strong> Citizens submit complaints via the platform with description and images.</li>
        <li><strong>Admin Review:</strong> Relevant municipal department receives, reviews, and assigns action.</li>
        <li><strong>Track Resolution:</strong> Citizens can track status </li>
    </ol>
</div>

<!-- WHY REQUIRED -->
<div class="section" id="about">
    <h2>Why CivicPulse Is Required</h2>
    <p>
        Many civic issues remain unresolved due to lack of communication.
        CivicPulse provides a digital platform for faster response,
        transparency, and proper tracking of complaints.
    </p>
    <ul>
        <li>Faster response by authorities</li>
        <li>Transparent tracking of complaints</li>
        <li>Reduction of citizen frustration</li>
        <li>Accountability in municipal services</li>
    </ul>
</div>

<!-- ECONOMIC IMPACT -->
<div class="section">
    <h2>How It Supports India’s Economic Growth</h2>
    <p>
        Proper infrastructure improves trade, business, and daily life.
        Clean and smart cities attract investment and tourism,
        strengthening India’s economy.
    </p>
    <p>
        Citizens and businesses benefit from timely resolution of civic issues,
        leading to better quality of life and higher productivity.
    </p>
</div>

<!-- SUCCESS STORIES -->
<div class="section">
    <h2>Success Stories</h2>
    <p>
        Cities that adopted CivicPulse have seen measurable improvements:
    </p>
    <ul>
        <li>City A: Reduced road repair response time by 75%</li>
        <li>City B: Garbage complaints resolved within 48 hours</li>
        <li>City C: Higher citizen satisfaction and engagement</li>
    </ul>
</div>

<!-- STATISTICS / IMPACT -->
<div class="section">
    <h2>Our Impact So Far</h2>
    <ul>
        <li>10,000+ complaints successfully resolved</li>
        <li>95% citizen satisfaction rate</li>
        <li>50+ municipalities onboarded</li>
        <li>Rapid response for critical civic issues</li>
    </ul>
</div>

<!-- CONTACT / CALL TO ACTION -->
<div class="section" id="contact">
    <h2>Get Involved / Contact Us</h2>
    <p>
        Citizens, municipal officials, and organizations can reach out to join or support CivicPulse.
        Your feedback helps improve governance and smart city initiatives.
    </p>
    <p>Email: <a href="mailto:support@civicpulse.in">support@civicpulse.in</a> </p>
    <a href="login.jsp" class="btn" style="display:inline-block;margin-top:1rem;padding:0.7rem 1.5rem;background:#2563eb;color:#fff;border-radius:8px;text-decoration:none;">Report an Issue Now</a>
</div>

<!-- FOOTER -->
<div class="footer">
    © 2026 CivicPulse | Smart Governance Initiative | 
    <a href="#" style="color:#2563eb;text-decoration:none;">Privacy Policy</a> |
    <a href="#" style="color:#2563eb;text-decoration:none;">Terms & Conditions</a>
</div>

</html>