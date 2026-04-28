package com.project;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/Login")
public class Login extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Redirect GET → login page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("login.jsp");
    }

    // Handle form submit
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM users WHERE username=? AND password=?"
            );

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                // ✅ Fetch NAME from DB
                String name = rs.getString("name");

                // ✅ Store in session
                HttpSession session = request.getSession();
                session.setAttribute("name", name);
                session.setAttribute("username", username);

                // ✅ Redirect to home
                response.sendRedirect("home.jsp");

            } else {
                // ❌ Login failed
                response.sendRedirect("login.jsp?error=1");
            }

        } catch (Exception e) {
            System.out.println(e);
        }
    }
}
