package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * Servlet implementation class CitizenDashboardServlet
 */
@WebServlet("/CitizenDashboardServlet")
public class CitizenDashboardServlet extends HttpServlet {
	
	    protected void doGet(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        HttpSession session = request.getSession(false);

	        if (session == null || session.getAttribute("userId") == null) {
	            response.sendRedirect("citizen_login.jsp");
	            return;
	        }

	        int userId = (int) session.getAttribute("userId");

	        try {
	            Connection con = DBConnection.getConnection();
	            String sql = "SELECT email, mobile FROM users WHERE user_id=?";
	            PreparedStatement ps = con.prepareStatement(sql);
	            ps.setInt(1, userId);

	            ResultSet rs = ps.executeQuery();

	            if (rs.next()) {
	                request.setAttribute("email", rs.getString("email"));
	                request.setAttribute("mobile", rs.getString("mobile"));
	            }

	            request.getRequestDispatcher("citizen_dashboard.jsp")
	                   .forward(request, response);

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	}
