package controller;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import util.DBConnection;

@WebServlet("/AdminRegisterServlet")
public class AdminRegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String department = request.getParameter("department");
        String district = request.getParameter("district");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if(password==null || !password.equals(confirmPassword)){
            response.sendRedirect("admin_register.jsp?error=2");
            return;
        }

        try(Connection con = DBConnection.getConnection()){

            PreparedStatement checkEmail = con.prepareStatement("SELECT * FROM admin WHERE email=?");
            checkEmail.setString(1,email);
            ResultSet rs = checkEmail.executeQuery();
            if(rs.next()){
                response.sendRedirect("admin_register.jsp?error=3");
                return;
            }

            String sql = "INSERT INTO admin (full_name,email,mobile,department,district,password) VALUES (?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, mobile);
            ps.setString(4, department);
            ps.setString(5, district);
            ps.setString(6, password); // TODO: hash password
            ps.executeUpdate();

            response.sendRedirect("admin_register.jsp?success=1");

        }catch(SQLException e){
            e.printStackTrace();
            response.sendRedirect("admin_register.jsp?error=3");
        }
    }
}
