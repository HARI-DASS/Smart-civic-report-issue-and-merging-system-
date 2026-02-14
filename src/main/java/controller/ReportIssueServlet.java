package controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import util.DBConnection;

@WebServlet("/ReportIssueServlet")
@MultipartConfig
public class ReportIssueServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "C:/CivicPulseUploads";

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Integer userId = (Integer) session.getAttribute("userId");

        String category = request.getParameter("category");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String place = request.getParameter("place");
        String district = request.getParameter("district");
        String state = request.getParameter("state");
        String pincode = request.getParameter("pincode");

        // Handle latitude & longitude safely
        double latitude = 0;
        double longitude = 0;
        try {
            latitude = Double.parseDouble(request.getParameter("latitude"));
            longitude = Double.parseDouble(request.getParameter("longitude"));
        } catch (Exception e) {
            response.sendRedirect("citizen_dashboard.jsp?error=location");
            return;
        }

        // Handle file upload
        String fileName = null;
        Part filePart = request.getPart("issueImage");
        if (filePart != null && filePart.getSize() > 0) {
            String originalName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            fileName = System.currentTimeMillis() + "_" + originalName;
            File uploadDir = new File(UPLOAD_DIR);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            filePart.write(UPLOAD_DIR + File.separator + fileName);
        }

        try (Connection con = DBConnection.getConnection()) {

            // 🔹 Find an admin in the same district
            Integer assignedOfficerId = null;
            try (PreparedStatement psAdmin = con.prepareStatement(
                    "SELECT admin_id FROM admin WHERE district=? LIMIT 1")) {
                psAdmin.setString(1, district);
                try (ResultSet rsAdmin = psAdmin.executeQuery()) {
                    if (rsAdmin.next()) {
                        assignedOfficerId = rsAdmin.getInt("admin_id");
                    }
                }
            }

            // 🔹 Insert the issue into DB
            String sqlInsert = "INSERT INTO issues "
                    + "(category, title, description, image_name, latitude, longitude, "
                    + "place, district, state, pincode, user_id, assigned_officer_id, status, created_at) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'Pending', NOW())";

            try (PreparedStatement psInsert = con.prepareStatement(sqlInsert)) {
                psInsert.setString(1, category);
                psInsert.setString(2, title);
                psInsert.setString(3, description);
                psInsert.setString(4, fileName); // nullable
                psInsert.setDouble(5, latitude);
                psInsert.setDouble(6, longitude);
                psInsert.setString(7, place);
                psInsert.setString(8, district);
                psInsert.setString(9, state);
                psInsert.setString(10, pincode);
                psInsert.setInt(11, userId);

                if (assignedOfficerId != null) {
                    psInsert.setInt(12, assignedOfficerId);
                } else {
                    psInsert.setNull(12, java.sql.Types.INTEGER); // no admin yet in district
                }

                psInsert.executeUpdate();
            }

            response.sendRedirect("citizen_dashboard.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("citizen_dashboard.jsp?error=1");
        }
    }
}
