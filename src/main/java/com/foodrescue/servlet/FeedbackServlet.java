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
@WebServlet("/FeedbackServlet")
public class FeedbackServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String rating = request.getParameter("rating");
        String message = request.getParameter("message");

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO feedback(name,rating,message) VALUES(?,?,?)");

            ps.setString(1, name);
            ps.setInt(2, Integer.parseInt(rating));
            ps.setString(3, message);

            int i = ps.executeUpdate();

            if(i > 0) {

                response.getWriter().println(
                        "<h1>Thank You For Your Feedback</h1>");
            }

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}
