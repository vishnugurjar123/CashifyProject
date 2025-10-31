package com.cashify.servlet_cashify_project.controller;

import java.io.IOException;

import com.cashify.servlet_cashify_project.dao.AdminDao;
import com.cashify.servlet_cashify_project.dao.DeliveryPersonDao;
import com.cashify.servlet_cashify_project.dao.UserDao;
import com.cashify.servlet_cashify_project.dto.Admin;
import com.cashify.servlet_cashify_project.dto.DeliveryPerson;
import com.cashify.servlet_cashify_project.dto.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(value="/login")
public class CashifyLoginController extends HttpServlet {

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession httpSession = req.getSession();

		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String role = req.getParameter("role");

		
				

		if (role.equalsIgnoreCase("admin")) {

			Admin admin = new AdminDao().getAdminByEmailDao(email);
			
			if (admin != null && admin.getPassword().equals(password)) {

				httpSession.setAttribute("adminSession", email);

				System.out.println("admin-logged in successfully");

				req.getRequestDispatcher("admin-home.jsp").forward(req, resp);

			} else {

				
				System.out.println("check with admin credentials!!!!");
				
				req.setAttribute("msg", "please check with your credentials");
				req.getRequestDispatcher("login.jsp").forward(req, resp);
			}
		} else if (role.equalsIgnoreCase("seller")) {

		} 
		else if (role.equalsIgnoreCase("deliveryperson")) {
	DeliveryPerson deliveryPerson=new DeliveryPersonDao().getDeliveryPersonByEmailDao(email);
			if (deliveryPerson != null && deliveryPerson.getPassword().equals(password)) {

				httpSession.setAttribute("userSession", email);

				System.out.println("user-logged in successfully");

				req.getRequestDispatcher("user-home.jsp").forward(req, resp);

			}
else {

				
				System.out.println("check with user credentials!!!!");
				
				req.setAttribute("msg", "please check with your credentials");
				req.getRequestDispatcher("login.jsp").forward(req, resp);
			}
		}
		
		
		else {

			User user = new UserDao().getUserByEmailDao(email);
			
			if (user != null && user.getPassword().equals(password)) {

				httpSession.setAttribute("userSession", email);
				HttpSession session = req.getSession();
				session.setAttribute("userId", user.getId()); // make sure user.getId() comes from DB
				System.out.println("User logged in successfully with ID: " + user.getId());


				System.out.println("user-logged in successfully");

				req.getRequestDispatcher("user-home.jsp").forward(req, resp);

			} 
		
		
else {

				
				System.out.println("check with user credentials!!!!");
				
				req.setAttribute("msg", "please check with your credentials");
				req.getRequestDispatcher("login.jsp").forward(req, resp);
			}
		
		}

	}
}