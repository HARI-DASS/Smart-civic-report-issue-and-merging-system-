package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;

import util.DBConnection;

@WebServlet("/TrackIssuesServlet")
public class TrackIssuesServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT issue_id, title, status, image_name, created_at " +
                         "FROM issues WHERE user_id=? ORDER BY issue_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            ArrayList<ArrayList<String>> issuesList = new ArrayList<>();

            while (rs.next()) {

                ArrayList<String> issue = new ArrayList<>();

                issue.add(rs.getString("issue_id"));
                issue.add(rs.getString("title"));
                issue.add(rs.getString("status"));
                issue.add(rs.getString("image_name"));

                Timestamp ts = rs.getTimestamp("created_at");
                issue.add(ts != null ? ts.toString() : "");

                issuesList.add(issue);
            }

            request.setAttribute("issues", issuesList);
            RequestDispatcher rd = request.getRequestDispatcher("track_issues.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

