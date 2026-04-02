//package com.genelink.controller;
//
//import java.io.IOException;
//import java.sql.*;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.*;
//import com.genelink.util.DBConnection;
//
//@WebServlet("/RegisterServlet")
//public class RegisterServlet extends HttpServlet {
//    private static final long serialVersionUID = 1L;
//
//    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        String user = request.getParameter("uname");
//        String pass = request.getParameter("pass");
//        String role = request.getParameter("role");
//
//        try (Connection conn = DBConnection.getOracleConnection()) {
//            // Topic 3.1: Insert new user into Oracle
//            // Note: Ensure you have a sequence SEQ_USER in Oracle
//            String sql = "INSERT INTO Users2 (User_ID, Username, Password, Role) VALUES (SEQ_USER.NEXTVAL, ?, ?, ?)";
//            PreparedStatement ps = conn.prepareStatement(sql);
//            ps.setString(1, user);
//            ps.setString(2, pass);
//            ps.setString(3, role);
//
//            int result = ps.executeUpdate();
//            if (result > 0) {
//                // Redirect to login after successful registration
//                response.sendRedirect("login.jsp?msg=Account Created Successfully");
//            }
//        } catch (Exception e) {
//            e.printStackTrace();
//            response.sendRedirect("register.jsp?error=Registration Failed");
//        }
//    }
//}

package com.genelink.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.genelink.util.DBConnection;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String user = request.getParameter("uname");
        String pass = request.getParameter("pass");
        String role = request.getParameter("role");

        try (Connection conn = DBConnection.getOracleConnection()) {
            // Topic 3.1: Insert into your User2 table using the sequence
            String sql = "INSERT INTO Users2 (User_ID, Username, Password, Role) VALUES (SEQ_USER2.NEXTVAL, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user);
            ps.setString(2, pass);
            ps.setString(3, role);

            int result = ps.executeUpdate();
            if (result > 0) {
                // Redirect to login page with a success message
                response.sendRedirect("login.jsp?msg=Registration Successful! Please Login.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=Registration Failed: " + e.getMessage());
        }
    }
}