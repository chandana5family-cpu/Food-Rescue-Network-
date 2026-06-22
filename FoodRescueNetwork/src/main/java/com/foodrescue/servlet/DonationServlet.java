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
@WebServlet("/DonationServlet")
public class DonationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String donorName =request.getParameter("donorName");

        String foodName =request.getParameter("foodName");

        String quantity =request.getParameter("quantity");

        String expiryTime =request.getParameter("expiryTime");

        String location =request.getParameter("location");
        
        Long Phoneno =Long.parseLong(request.getParameter("phoneno"));

        try {

            Connection con =DBConnection.getConnection();

            PreparedStatement ps =con.prepareStatement("insert into donations(donor_name,food_name,quantity,expiry_time,location,status,phoneno) values(?,?,?,?,?,?,?)");
            
           
            ps.setString(1, donorName);
            ps.setString(2, foodName);
            ps.setString(3, quantity);
            ps.setString(4, expiryTime);
            ps.setString(5, location);
            ps.setString(6, "Available");
            ps.setLong(7, Phoneno);

            ps.executeUpdate();

            response.sendRedirect("viewDonations.jsp");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}
