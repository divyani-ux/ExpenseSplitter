package com.project;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/Signup")
public class Signup extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            //  Check duplicate username
            PreparedStatement check = con.prepareStatement(
                    "SELECT * FROM users WHERE username=?"
            );
            check.setString(1, username);
            ResultSet rs = check.executeQuery();

            if (rs.next()) {
                //  already exists
                response.sendRedirect("login.jsp?error=exists");
                return;
            }

            if (password.length() < 6) {
                response.sendRedirect("login.jsp?error=weak");
                return;
            }

            // 🔥 3. Insert user
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO users(name, username, password) VALUES (?, ?, ?)"
            );

            ps.setString(1, name);
            ps.setString(2, username);
            ps.setString(3, password);

            int i = ps.executeUpdate();

            if (i > 0) {
                response.sendRedirect("login.jsp?success=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}