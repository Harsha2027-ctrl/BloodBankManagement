package com.bloodbank.controller;

import com.bloodbank.dao.RequestDAO;
import com.bloodbank.model.BloodRequest;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/RequestServlet")
public class RequestServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        BloodRequest req = new BloodRequest();
        req.setPatientName(request.getParameter("patientName"));
        req.setBloodGroup(request.getParameter("bloodGroup"));
        req.setUnits(Integer.parseInt(request.getParameter("units")));
        req.setHospital(request.getParameter("hospital"));
        req.setContact(request.getParameter("contact"));

        try {
            new RequestDAO().addRequest(req);
            response.sendRedirect("success.jsp?msg=Blood Request Submitted");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}