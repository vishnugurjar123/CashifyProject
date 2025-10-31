package com.cashify.servlet_cashify_project.connection;

import java.sql.Connection;
import com.mysql.cj.jdbc.Driver;

import java.sql.DriverManager;
import java.sql.SQLException;

public class CashifyConnection {

	public static Connection getCashifyConnection() {

		try {
			Driver driver = new Driver();
			DriverManager.registerDriver(driver);

			String url = "jdbc:mysql://localhost:3306/cashify";
			String user = "root";
			String pass = "jbmr123";
			return DriverManager.getConnection(url, user, pass);
		} catch (SQLException e) {
			e.printStackTrace();
			return null;

		}

	}
}
