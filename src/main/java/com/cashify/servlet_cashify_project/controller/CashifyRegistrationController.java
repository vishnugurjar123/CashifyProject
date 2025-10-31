package com.cashify.servlet_cashify_project.controller;

import java.io.IOException;

import com.cashify.servlet_cashify_project.dao.DeliveryPersonDao;
import com.cashify.servlet_cashify_project.dao.UserDao;
import com.cashify.servlet_cashify_project.dto.DeliveryPerson;
import com.cashify.servlet_cashify_project.dto.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(value = "/register")
public class CashifyRegistrationController extends HttpServlet {

	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int id = Integer.parseInt(req.getParameter("id"));
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		long phone  = Long.parseLong(req.getParameter("phone"));
		
		String role = req.getParameter("role");
		
		if(role.equalsIgnoreCase("user")) {
			//user dao
			
			User user = new User(id, name, email, password, phone);
			
			User user2=new UserDao().saveUserDao(user);
			
			if(user2!=null) {
				System.out.println("userRegistered success");
				
				req.getRequestDispatcher("login.jsp").forward(req, resp);
			}
		}
//		if(role.equalsIgnoreCase("admin")) {
//			//user dao
//			
//			User user = new User(id, name, email, password, phone);
//			
//			User user2=new UserDao().saveUserDao(user);
//			
//			if(user2!=null) {
//				System.out.println("userRegistered success");
//				
//				req.getRequestDispatcher("login.jsp").forward(req, resp);
//			}
//		}
		
		
		else if(role.equalsIgnoreCase("seller")) {
			//seller dao
		}else {
			// delivery person
			String role1 = req.getParameter("role");
			
			if(role1.equalsIgnoreCase("deliveryperson")) {
			
				
				DeliveryPerson user = new DeliveryPerson(id, name, email, password, phone);
				
				DeliveryPerson user2=new DeliveryPersonDao().saveDeliveryDao(user);
				
				if(user2!=null) {
					System.out.println("deliveryperson Registered success");
					
					req.getRequestDispatcher("login.jsp").forward(req, resp);
				}
		}
	}
}
}