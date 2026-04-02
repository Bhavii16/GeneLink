package com.genelink.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.genelink.util.DBConnection;

@WebServlet("/DeleteUser") // Matches the link in adminDashboard.jsp 
public class DeleteUserServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 6571500915629244688L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String id = request.getParameter("id");

        try (Connection conn = DBConnection.getOracleConnection()) {
            // First, delete from child tables if necessary, then the main user table
            String sql = "DELETE FROM Users2 WHERE User_ID = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(id));
            ps.executeUpdate();
            
            response.sendRedirect("adminDashboard.jsp?msg=User Removed");
        } catch (Exception e) {
            response.sendRedirect("adminDashboard.jsp?error=Delete Failed");
        }
    }
}
