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
@WebServlet("/RequestServlet")
public class RequestServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String donationId =
                request.getParameter("donationId");

        String ngoName =
                request.getParameter("ngoName");

        try {

            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(
                    "INSERT INTO requests(donation_id, ngo_name, status) VALUES(?,?,?)"
                    );

            ps.setInt(1,
                    Integer.parseInt(donationId));

            ps.setString(2, ngoName);

            ps.setString(3, "Pending");

            int i = ps.executeUpdate();

            if(i > 0){
                response.sendRedirect("myRequests.jsp");
            }
        } catch(Exception e) {

            e.printStackTrace();

        }

    }
}