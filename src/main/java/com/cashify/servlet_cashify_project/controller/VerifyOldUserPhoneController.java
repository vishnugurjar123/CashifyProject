package com.cashify.servlet_cashify_project.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.cashify.servlet_cashify_project.dao.OldPhoneDao;

@WebServlet("/verifyOldPhone")
public class VerifyOldUserPhoneController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String action = request.getParameter("action");

        OldPhoneDao dao = new OldPhoneDao();

        if ("Update".equals(action)) {
            String verification = request.getParameter("verification");
            boolean updated = dao.updateOldPhoneVerification(verification, id);
            if (updated) {
                request.setAttribute("message", "Verification updated successfully!");
            } else {
                request.setAttribute("message", "Failed to update verification.");
            }

        } else if ("Delete".equals(action)) {
            boolean deleted = dao.deleteOldPhoneVerification(id);
            if (deleted) {
                request.setAttribute("message", "Record deleted successfully!");
            } else {
                request.setAttribute("message", "Failed to delete record.");
            }
        }

       
        request.getRequestDispatcher("user-oldphone.jsp").forward(request, response);
    }
}
