package controller;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import util.DBConnection;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try(Connection con = DBConnection.getConnection()){
            PreparedStatement ps = con.prepareStatement("SELECT * FROM admin WHERE email=? AND password=?");
            ps.setString(1,email);
            ps.setString(2,password);
            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                HttpSession session = request.getSession();
                session.setAttribute("admin_id", rs.getInt("admin_id"));
                session.setAttribute("adminFullName", rs.getString("full_name"));
                session.setAttribute("adminDept", rs.getString("department"));
                session.setAttribute("adminDistrict", rs.getString("district"));
                response.sendRedirect("admin_dashboard.jsp");
            } else {
                response.sendRedirect("admin_register.jsp?error=invalid");
            }

        }catch(SQLException e){
            e.printStackTrace();
            response.sendRedirect("admin_register.jsp?error=server");
        }
    }
}
