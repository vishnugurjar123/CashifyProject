package com.cashify.servlet_cashify_project.controller;

import java.io.IOException;
import com.cashify.servlet_cashify_project.dao.CartItemDao;
import com.cashify.servlet_cashify_project.dao.OldPhoneDao;
import com.cashify.servlet_cashify_project.dto.CartItems;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(value = "/updateCartItems")
public class IncDecController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("itemsId"));
        String action = req.getParameter("action"); // increase, decrease, or delete

        CartItemDao cartItemDao = new CartItemDao();
        CartItems cartItems = cartItemDao.getCartItemsByItemsIdDao(id);

        if (cartItems == null) {
            resp.sendRedirect("user-cart.jsp");
            return;
        }

        double price = new OldPhoneDao().getOldPhonePriceByIdDao(cartItems.getProductid());
        int updateQuantity = cartItems.getQuantity();

        //Handle different actions
        if ("increase".equalsIgnoreCase(action)) {
            updateQuantity++;
        } else if ("decrease".equalsIgnoreCase(action) && updateQuantity > 1) {
            updateQuantity--;
        } else if ("delete".equalsIgnoreCase(action)) {
            boolean deleted = cartItemDao.deleteCartItemByIdDao(id);
            if (deleted) {
                resp.sendRedirect("user-cart.jsp");
                return;
            } else {
                resp.getWriter().write(" Failed to delete cart item.");
                return;
            }
        }

        double updatePrice = price * updateQuantity;
        boolean updated = cartItemDao.updateCartItemsQuantityAndPriceDao(updateQuantity, updatePrice, id);

        if (updated) {
            resp.sendRedirect("user-cart.jsp");
        } else {
            resp.getWriter().write(" Failed to update cart item.");
        }
    }
}
