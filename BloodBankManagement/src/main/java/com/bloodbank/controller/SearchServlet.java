package com.bloodbank.controller;

import com.bloodbank.dao.DonorDAO;
import com.bloodbank.model.Donor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Get parameters
        String rawBloodGroup = request.getParameter("bloodGroup");
        String rawCity = request.getParameter("city");

        // 2. Clean and make them final for the Lambda closure
        final String searchBlood = (rawBloodGroup != null) ? rawBloodGroup.trim() : "";
        final String searchCity = (rawCity != null) ? rawCity.trim() : "";

        try {
            List<Donor> allDonors = new DonorDAO().getAllDonors();

            // 3. Apply a single combined filter (AND Logic)
            List<Donor> filtered = allDonors.stream()
                .filter(d -> {
                    // Check Blood Group match (True if search is empty OR it matches)
                    boolean matchesBlood = searchBlood.isEmpty() || 
                        (d.getBloodGroup() != null && d.getBloodGroup().equalsIgnoreCase(searchBlood));
                    
                    // Check City match (True if search is empty OR it matches)
                    boolean matchesCity = searchCity.isEmpty() || 
                        (d.getCity() != null && d.getCity().equalsIgnoreCase(searchCity));
                    
                    // Return true ONLY if both conditions are met
                    return matchesBlood && matchesCity;
                })
                .collect(Collectors.toList());

            // 4. Send back to JSP
            request.setAttribute("donors", filtered);
            request.getRequestDispatcher("search-donors.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}