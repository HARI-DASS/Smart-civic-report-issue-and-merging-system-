package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import util.DBConnection;

@WebServlet("/UpdateIssueStatusServlet")
public class UpdateIssueStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int issueId = Integer.parseInt(request.getParameter("issueId"));
        String newStatus = request.getParameter("newStatus");

        try (Connection con = DBConnection.getConnection()) {
            if("Rejected".equalsIgnoreCase(newStatus)){
                PreparedStatement ps = con.prepareStatement("DELETE FROM issues WHERE issue_id=?");
                ps.setInt(1, issueId);
                ps.executeUpdate();
                ps.close();
            } else {
                PreparedStatement ps = con.prepareStatement("UPDATE issues SET status=? WHERE issue_id=?");
                ps.setString(1, newStatus);
                ps.setInt(2, issueId);
                ps.executeUpdate();
                ps.close();
            }
        } catch(Exception e) { e.printStackTrace(); }

        response.sendRedirect("admin_dashboard.jsp");
    }
}
