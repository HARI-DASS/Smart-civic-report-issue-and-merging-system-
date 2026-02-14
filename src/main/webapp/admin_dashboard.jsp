<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Issue" %>

<%
    if(session.getAttribute("admin_id") == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }
    
    String adminName = (String) session.getAttribute("full_name");
    String department = (String) session.getAttribute("department");
    String officeLocation = (String) session.getAttribute("office_location");
    Integer adminId = (Integer) session.getAttribute("admin_id");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CivicPulse Admin Dashboard</title>
<style>
/* --- Apply your CSS from login/register page --- */

body { font-family: 'Segoe UI', sans-serif; background:#fffdf2; color:#000; margin:0; }
h2 { background:#facc15; padding:1rem; margin:0; color:#000; box-shadow:0 4px 10px rgba(0,0,0,0.1); text-align:center;}
input, select { width:100%; padding:0.75rem; margin:0.6rem 0; border-radius:6px; border:1px solid #000; background:#fff; color:#000; font-size:14px;}
button { padding:0.5rem 1rem; border-radius:6px; border:none; background:#facc15; color:#000; font-weight:bold; cursor:pointer; transition:0.3s;}
button:hover { background:#fcd34d; }
a { color:#000; font-weight:500; text-decoration:none; }
a:hover { text-decoration:underline; }
p[style*="color:red"] { color:#ef4444 !important; font-weight:500;}
p[style*="color:green"] { color:#10b981 !important; font-weight:500;}

/* Dashboard specific */
.admin-header { display:flex; justify-content:space-between; align-items:center; padding:1rem 2rem; background:#facc15; color:#000; box-shadow:0 4px 8px rgba(0,0,0,0.1); position:sticky; top:0; z-index:100;}
.header-left h1 { margin:0; }
.header-right { display:flex; gap:0.5rem; }
.header-right button, .header-right a { border:none; background:#facc15; padding:0.5rem 1rem; border-radius:6px; cursor:pointer; text-decoration:none; color:#000; font-weight:bold; transition:0.3s; }
.header-right button:hover, .header-right a:hover { background:#fcd34d; }

.dashboard-container { display:flex; min-height:calc(100vh - 70px); }
.sidebar { width:220px; background:#fff; padding:1rem; border-right:1px solid #000; }
.sidebar ul { list-style:none; padding:0; margin:0; }
.nav-item { padding:0.6rem 1rem; cursor:pointer; border-radius:6px; margin-bottom:0.3rem; transition:0.3s; }
.nav-item:hover, .nav-item.active { background:#fcd34d; font-weight:bold; }
.content-area { flex:1; padding:1rem; }

/* Sections */
.content-section { display:none; }
.content-section.active { display:block; }
.stat-box { background:#fff; padding:1rem; border-radius:10px; text-align:center; margin-bottom:1rem; box-shadow:0 4px 6px rgba(0,0,0,0.08); }
.complaints-table { width:100%; border-collapse:collapse; background:#fff; border-radius:10px; overflow:hidden; margin-top:1rem; }
.complaints-table th, .complaints-table td { padding:0.75rem 1rem; text-align:left; border:1px solid #000; }
.complaints-table th { background:#facc15; color:#000; }
.status-pending { background:#f59e0b; color:white; padding:0.2rem 0.5rem; border-radius:4px; }
.status-approved { background:#10b981; color:white; padding:0.2rem 0.5rem; border-radius:4px; }
.status-rejected { background:#ef4444; color:white; padding:0.2rem 0.5rem; border-radius:4px; }
.status-in-progress { background:#3b82f6; color:white; padding:0.2rem 0.5rem; border-radius:4px; }
.status-resolved { background:#6366f1; color:white; padding:0.2rem 0.5rem; border-radius:4px; }
</style>
</head>
<body>

<header class="admin-header">
    <div class="header-left"><h1>CivicPulse Admin</h1></div>
    <div class="header-right">
        <a href="#" onclick="showSection('profile')">Profile</a>
        <button onclick="window.location.href='LogoutServlet'">Logout</button>
    </div>
</header>

<div class="dashboard-container">
    <aside class="sidebar">
        <ul>
            <li class="nav-item active" onclick="showSection('dashboard', this)">Dashboard</li>
            <li class="nav-item" onclick="showSection('all-issues', this)">All Issues</li>
            <li class="nav-item" onclick="showSection('assigned-issues', this)">Assigned Issues</li>
        </ul>
    </aside>

    <main class="content-area">
       <!-- Dashboard -->
<section id="dashboard" class="content-section active">
    <div class="stat-box">
        <h3>Issue Statistics</h3>
        <p>Total: <%= request.getAttribute("total") %></p>
        <p>Pending: <%= request.getAttribute("pending") %></p>
        <p>Approved: <%= request.getAttribute("approved") %></p>
        <p>Rejected: <%= request.getAttribute("rejected") %></p>
        <p>In Progress: <%= request.getAttribute("inProgress") %></p>
        <p>Resolved: <%= request.getAttribute("resolved") %></p>
    </div>
</section>

<%
    List<model.Issue> issues = (List<model.Issue>) request.getAttribute("issues");
    if (issues != null && !issues.isEmpty()) {
        for (model.Issue issue : issues) {
            String statusCls = issue.getStatus().toLowerCase().replace(" ", "-");
%>
<tr>
    <td><%= issue.getId() %></td>
    <td><%= issue.getCategory() %></td>
    <td><%= issue.getTitle() %></td>
    <td><%= issue.getPlace() %>, <%= issue.getDistrict() %></td>
    <td><span class="status-<%= statusCls %>"><%= issue.getStatus() %></span></td>
    <td><%= issue.getCreatedAt() %></td>
</tr>
<%
        }
    } else {
%>
<tr><td colspan="6">No issues found.</td></tr>
<%
    }
%>


        <!-- Assigned Issues -->
        <section id="assigned-issues" class="content-section">
            <h3>Assigned Issues</h3>
            <table class="complaints-table">
                <thead>
                    <tr>
                        <th>ID</th><th>Category</th><th>Title</th><th>Location</th><th>Status</th><th>Date</th><th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try (Connection con = DBConnection.getConnection();
                             PreparedStatement ps = con.prepareStatement("SELECT * FROM issues WHERE assigned_officer_id=? ORDER BY created_at DESC")) {
                            ps.setInt(1, adminId);
                            try (ResultSet rs = ps.executeQuery()) {
                                while(rs.next()) {
                                    int issueId = rs.getInt("issue_id");
                                    String statusCls = rs.getString("status").toLowerCase().replace(" ", "-");
                    %>
                    <tr>
                        <td><%= issueId %></td>
                        <td><%= rs.getString("category") %></td>
                        <td><%= rs.getString("title") %></td>
                        <td><%= rs.getString("place") %>, <%= rs.getString("district") %></td>
                        <td class="status-<%= statusCls %>"><%= rs.getString("status") %></td>
                        <td><%= rs.getTimestamp("created_at") %></td>
                        <td>
                            <form action="UpdateIssueStatusServlet" method="post">
                                <input type="hidden" name="issueId" value="<%= issueId %>">
                                <select name="newStatus">
                                    <option value="">--Change Status--</option>
                                    <option value="Pending">Pending</option>
                                    <option value="Approved">Approved</option>
                                    <option value="Resolved">Resolved</option>
                                    <option value="Rejected">Rejected</option>
                                </select>
                                <button type="submit">Update</button>
                            </form>
                        </td>
                    </tr>
                    <%
                                }
                            }
                        } catch(Exception e) { e.printStackTrace(); }
                    %>
                </tbody>
            </table>
        </section>

        <!-- Profile -->
        <section id="profile" class="content-section">
            <h3>Admin Profile</h3>
            <p><strong>Name:</strong> <%= adminName %></p>
            <p><strong>Department:</strong> <%= department %></p>
            <p><strong>Office Location:</strong> <%= officeLocation %></p>
        </section>

    </main>
</div>

<script>
function showSection(id, el){
    document.querySelectorAll('.content-section').forEach(s=>s.classList.remove('active'));
    if(el){
        document.querySelectorAll('.nav-item').forEach(n=>n.classList.remove('active'));
        el.classList.add('active');
    }
    document.getElementById(id).classList.add('active');
}
</script>

</body>
</html>