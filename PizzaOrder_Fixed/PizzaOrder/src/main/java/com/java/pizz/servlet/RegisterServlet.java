package com.java.pizz.servlet;

import com.java.pizz.bean.UserProfile;
import com.java.pizz.dao.UserDAO;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        UserProfile p = new UserProfile();
        p.setFirstName(req.getParameter("firstName"));
        p.setLastName(req.getParameter("lastName"));
        p.setGender(req.getParameter("gender"));
        p.setAddressLine1(req.getParameter("addressLine1"));
        p.setAddressLine2(req.getParameter("addressLine2"));
        p.setCity(req.getParameter("city"));
        p.setState(req.getParameter("state"));
        p.setZipCode(req.getParameter("zipCode"));
        p.setEmail(req.getParameter("email"));
        p.setPhoneNumber(req.getParameter("phoneNumber"));

        String password = req.getParameter("password");
        try {
            String userId = new UserDAO().registerUser(p, password);
            req.setAttribute("userId", userId);
            req.getRequestDispatcher("/register_success.jsp").forward(req, res);
        } catch (Exception e) {
            req.setAttribute("error", "Registration failed: " + e.getMessage());
            req.getRequestDispatcher("/register.jsp").forward(req, res);
        }
    }
}
