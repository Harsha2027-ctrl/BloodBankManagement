package com.bloodbank.controller;

import com.bloodbank.dao.HibernateUtil;
import com.bloodbank.model.Donor;
import org.hibernate.Session;
import org.hibernate.Transaction;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/HibernateDonorServlet")
public class HibernateDonorServlet extends HttpServlet {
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

        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;

        try {
            tx = session.beginTransaction();
            session.save(donor);
            tx.commit();
            response.sendRedirect("success.jsp?msg=Donor Saved Successfully using Hibernate");
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        } finally {
            session.close();
        }
    }
}