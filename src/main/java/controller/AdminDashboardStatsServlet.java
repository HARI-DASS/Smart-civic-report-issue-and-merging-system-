package controller;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import util.DBConnection;
import model.Issue;

@WebServlet("/AdminDashboard")
public class AdminDashboardStatsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("district") == null) {
            response.sendRedirect("admin_login.jsp");
            return;
        }

        String district = (String) session.getAttribute("district");
        Integer adminId = (Integer) session.getAttribute("admin_id");

        // ---- Fetch statistics ----
        int total=0, pending=0, approved=0, rejected=0, inProgress=0, resolved=0;
        String statsSql = "SELECT status, COUNT(*) AS count FROM issues WHERE district=? GROUP BY status";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(statsSql)) {
            ps.setString(1, district);
            try (ResultSet rs = ps.executeQuery()) {
                while(rs.next()) {
                    String status = rs.getString("status").toLowerCase();
                    int count = rs.getInt("count");
                    total += count;
                    switch(status) {
                        case "pending": pending = count; break;
                        case "approved": approved = count; break;
                        case "rejected": rejected = count; break;
                        case "in progress": inProgress = count; break;
                        case "resolved": resolved = count; break;
                    }
                }
            }
        } catch(Exception e){ e.printStackTrace(); }

        request.setAttribute("total", total);
        request.setAttribute("pending", pending);
        request.setAttribute("approved", approved);
        request.setAttribute("rejected", rejected);
        request.setAttribute("inProgress", inProgress);
        request.setAttribute("resolved", resolved);

        // ---- Fetch all issues for this district ----
        List<Issue> issues = new ArrayList<>();
        String issuesSql = "SELECT * FROM issues WHERE district=? ORDER BY created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(issuesSql)) {
            ps.setString(1, district);
            try (ResultSet rs = ps.executeQuery()) {
                while(rs.next()) {
                    issues.add(new Issue(
                        rs.getInt("issue_id"),
                        rs.getString("category"),
                        rs.getString("title"),
                        rs.getString("place"),
                        rs.getString("district"),
                        rs.getString("status"),
                        rs.getDate("created_at")
                    ));
                }
            }
        } catch(Exception e){ e.printStackTrace(); }

        request.setAttribute("issues", issues);
        request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);
    }
}
