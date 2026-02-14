package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import util.DBConnection;
import model.Issue;

@WebServlet("/AdminAllIssues")
public class AdminAllIssuesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("officeLocation") == null) {
            response.sendRedirect("admin_login.jsp");
            return;
        }

        String officeLocation = (String) session.getAttribute("officeLocation");

        List<Issue> issues = new ArrayList<>();

        String sql = "SELECT * FROM issues WHERE office_location=? ORDER BY created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, officeLocation);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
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

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("issues", issues);
        request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);
    }
}
