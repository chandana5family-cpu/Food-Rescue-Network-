package com.foodrescue.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.foodrescue.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@SuppressWarnings("serial")
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM users WHERE email=? AND password=?");

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                String role = rs.getString("role");

                HttpSession session =request.getSession();

                session.setAttribute("username",rs.getString("name"));

                session.setAttribute("role",role);

                if(role.equalsIgnoreCase("Donor")) {

                    response.sendRedirect("donorDashboard.html");

                }
                else if(role.equalsIgnoreCase("NGO")) {

                    response.sendRedirect("ngoDashboard.jsp");

                }
                else if(role.equalsIgnoreCase("Admin")) {

                    response.sendRedirect("adminDashboard.jsp");

                }
                else if(role.equalsIgnoreCase("Volunteer")) {

                    response.sendRedirect("volunteerDashboard.jsp");

                }
                else {

                    response.getWriter().println( "Invalid Role");
                 }

            }
            else {

                response.getWriter().println( "<h3>Invalid Email or Password</h3>");

            }

        }
        catch(Exception e) {

            e.printStackTrace();

        }

    }
}