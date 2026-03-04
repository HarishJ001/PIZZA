package com.java.pizz.servlet;

import com.java.pizz.bean.PizzaOrder;
import com.java.pizz.dao.OrderDAO;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null) { res.sendRedirect(req.getContextPath() + "/index.jsp"); return; }
        String userId = (String) session.getAttribute("userId");
        String action = req.getParameter("action");
        OrderDAO dao  = new OrderDAO();

        if ("confirm".equals(action)) {
            PizzaOrder order = new PizzaOrder();
            order.setUserId(userId);
            order.setStoreId(req.getParameter("storeId"));
            order.setTotalPrice(Double.parseDouble(req.getParameter("totalPrice")));
            order.setShippingAddress(req.getParameter("shippingAddress"));
            order.setShippingCity(req.getParameter("shippingCity"));
            order.setShippingZip(req.getParameter("shippingZip"));
            order.setCreditCardNumber(req.getParameter("creditCardNumber"));
            try {
                String orderId = dao.placeOrder(order);
                req.setAttribute("orderId", orderId);
                req.getRequestDispatcher("/customer/orderSuccess.jsp").forward(req, res);
            } catch (Exception e) {
                req.setAttribute("error", e.getMessage());
                req.getRequestDispatcher("/customer/cart.jsp").forward(req, res);
            }

        } else if ("cancel".equals(action)) {
            dao.cancelOrder(req.getParameter("orderId"));
            res.sendRedirect(req.getContextPath() + "/customer/myOrders.jsp");

        } else if ("updateStatus".equals(action)) {
            dao.updateOrderStatus(req.getParameter("orderId"), req.getParameter("orderStatus"));
            res.sendRedirect(req.getContextPath() + "/admin/orderList.jsp");
        }
    }
}
