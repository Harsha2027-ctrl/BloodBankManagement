package com.bloodbank.controller;

import com.bloodbank.dao.DonorDAO;
import com.bloodbank.model.Donor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DonorServlet")
public class DonorServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Donor donor = new Donor();
        donor.setName(request.getParameter("name"));
        donor.setBloodGroup(request.getParameter("bloodGroup"));
        donor.setAge(Integer.parseInt(request.getParameter("age")));
        donor.setGender(request.getParameter("gender"));
        donor.setContact(request.getParameter("contact"));
        donor.setAddress(request.getParameter("address"));
        donor.setLastDonationDate(request.getParameter("lastDonationDate"));
        donor.setCity(request.getParameter("city"));

        try {
            new DonorDAO().addDonor(donor);
            response.sendRedirect("success.jsp?msg=Donor Registered Successfully");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}