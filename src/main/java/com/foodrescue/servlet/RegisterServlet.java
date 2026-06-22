package com.foodrescue.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.foodrescue.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        String name = request.getParameter("name");

        String email =request.getParameter("email");

        String password =request.getParameter("password");

        String role =request.getParameter("role");

        try {

            Connection con =DBConnection.getConnection();

            PreparedStatement ps =con.prepareStatement("insert into users(name,email,password,role) values(?,?,?,?)");

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, role);

            int i = ps.executeUpdate();

            if(i > 0) {

                response.sendRedirect("login.html");

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

    }
}