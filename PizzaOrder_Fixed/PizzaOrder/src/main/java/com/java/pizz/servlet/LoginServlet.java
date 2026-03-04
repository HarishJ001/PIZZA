package com.java.pizz.servlet;

import com.java.pizz.dao.UserDAO;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String userId   = req.getParameter("userId").trim();
        String password = req.getParameter("password").trim();

        UserDAO dao = new UserDAO();
        String result = dao.login(userId, password);

        if ("A".equals(result)) {
            HttpSession session = req.getSession();
            session.setAttribute("userId",   userId);
            session.setAttribute("userType", "A");
            res.sendRedirect(req.getContextPath() + "/admin/dashboard.jsp");
        } else if ("C".equals(result)) {
            HttpSession session = req.getSession();
            session.setAttribute("userId",   userId);
            session.setAttribute("userType", "C");
            res.sendRedirect(req.getContextPath() + "/customer/dashboard.jsp");
        } else if ("INVALID".equals(result)) {
            req.setAttribute("error", "Incorrect password.");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
        } else {
            req.setAttribute("error", "User ID not found.");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
        }
    }
}
