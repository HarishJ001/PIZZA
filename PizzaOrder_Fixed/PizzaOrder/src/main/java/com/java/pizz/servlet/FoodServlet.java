package com.java.pizz.servlet;

import com.java.pizz.bean.FoodItem;
import com.java.pizz.dao.FoodDAO;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/FoodServlet")
public class FoodServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        FoodDAO dao = new FoodDAO();

        if ("add".equals(action)) {
            FoodItem f = new FoodItem();
            f.setFoodName(req.getParameter("foodName"));
            f.setFoodType(req.getParameter("foodType"));
            f.setFoodSize(req.getParameter("foodSize"));
            f.setQuantity(Integer.parseInt(req.getParameter("quantity")));
            f.setPrice(Double.parseDouble(req.getParameter("price")));
            dao.addFood(f);

        } else if ("update".equals(action)) {
            FoodItem f = dao.getFoodById(req.getParameter("foodId"));
            f.setFoodName(req.getParameter("foodName"));
            f.setFoodType(req.getParameter("foodType"));
            f.setFoodSize(req.getParameter("foodSize"));
            f.setQuantity(Integer.parseInt(req.getParameter("quantity")));
            f.setPrice(Double.parseDouble(req.getParameter("price")));
            dao.updateFood(f);

        } else if ("delete".equals(action)) {
            dao.deleteFood(req.getParameter("foodId"));
        }
        res.sendRedirect(req.getContextPath() + "/admin/foodList.jsp");
    }
}
