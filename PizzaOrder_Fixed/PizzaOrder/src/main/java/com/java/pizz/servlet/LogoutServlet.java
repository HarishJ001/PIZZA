package com.java.pizz.servlet;

import com.java.pizz.dao.UserDAO;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            String userId = (String) session.getAttribute("userId");
            if (userId != null) new UserDAO().logout(userId);
            session.invalidate();
        }
        res.sendRedirect(req.getContextPath() + "/index.jsp");
    }
}
