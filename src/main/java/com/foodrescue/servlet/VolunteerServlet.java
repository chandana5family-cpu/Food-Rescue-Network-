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
@WebServlet("/VolunteerServlet")
public class VolunteerServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String donationId =
                request.getParameter("donationId");

        String status =
                request.getParameter("status");

        try {

            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(
                    "UPDATE donations SET status=? WHERE donation_id=?");

            ps.setString(1, status);

            ps.setInt(2,
                    Integer.parseInt(donationId));

            int i = ps.executeUpdate();

            if(i > 0) {

                response.getWriter().println(
                        "<h1>Status Updated Successfully!</h1>");
            }

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}