package com.bloodbank.controller;

import com.bloodbank.dao.DonorDAO;
import com.bloodbank.dao.RequestDAO;
import com.bloodbank.model.BloodRequest;
import com.bloodbank.model.Donor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Donor> donors = new DonorDAO().getAllDonors();
            List<BloodRequest> requests = new RequestDAO().getAllRequests();

            request.setAttribute("donors", donors);
            request.setAttribute("requests", requests);
            request.getRequestDispatcher("admin-dashboard.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        int reqId = Integer.parseInt(request.getParameter("reqId"));

        try {
            RequestDAO dao = new RequestDAO();
            if ("approve".equals(action)) {
                dao.updateRequestStatus(reqId, "APPROVED");
            } else if ("reject".equals(action)) {
                dao.updateRequestStatus(reqId, "REJECTED");
            }
            response.sendRedirect("AdminServlet");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}