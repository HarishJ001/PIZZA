package com.java.pizz.servlet;

import com.java.pizz.bean.*;
import com.java.pizz.dao.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null) { res.sendRedirect(req.getContextPath() + "/index.jsp"); return; }
        String userId = (String) session.getAttribute("userId");
        String action = req.getParameter("action");
        OrderDAO dao  = new OrderDAO();

        if ("add".equals(action)) {
            String foodId  = req.getParameter("foodId");
            int    qty     = Integer.parseInt(req.getParameter("quantity"));
            FoodItem food  = new FoodDAO().getFoodById(foodId);
            Cart cart = new Cart();
            cart.setUserId(userId);
            cart.setFoodId(foodId);
            cart.setQuantity(qty);
            cart.setCost(food.getPrice() * qty);
            dao.addToCart(cart);
            res.sendRedirect(req.getContextPath() + "/customer/dashboard.jsp");

        } else if ("remove".equals(action)) {
            dao.removeFromCart(Integer.parseInt(req.getParameter("cartId")));
            res.sendRedirect(req.getContextPath() + "/customer/cart.jsp");
        }
    }
}
