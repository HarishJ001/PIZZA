package com.java.pizz.servlet;

import com.java.pizz.bean.PizzaStore;
import com.java.pizz.dao.StoreDAO;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/StoreServlet")
public class StoreServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        StoreDAO dao = new StoreDAO();
        if ("add".equals(action)) {
            PizzaStore st = new PizzaStore();
            st.setStoreName(req.getParameter("storeName"));
            st.setAddressLine1(req.getParameter("addressLine1"));
            st.setCity(req.getParameter("city"));
            st.setState(req.getParameter("state"));
            st.setZipCode(req.getParameter("zipCode"));
            dao.addStore(st);
        } else if ("delete".equals(action)) {
            dao.deleteStore(req.getParameter("storeId"));
        }
        res.sendRedirect(req.getContextPath() + "/admin/storeList.jsp");
    }
}
