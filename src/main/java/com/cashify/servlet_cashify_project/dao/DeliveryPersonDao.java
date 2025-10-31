package com.cashify.servlet_cashify_project.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.cashify.servlet_cashify_project.connection.CashifyConnection;
import com.cashify.servlet_cashify_project.dto.DeliveryPerson;

public class DeliveryPersonDao {

    Connection conn = CashifyConnection.getCashifyConnection();

    // Save new Delivery Person (Registration)
    public DeliveryPerson saveDeliveryDao(DeliveryPerson dp) {
        String insertInto = "INSERT INTO deliveryperson(id, name, email, password, phone) VALUES (?, ?, ?, ?, ?)";

        try {
            PreparedStatement ps = conn.prepareStatement(insertInto);

            ps.setInt(1, dp.getId());
            ps.setString(2, dp.getName());
            ps.setString(3, dp.getEmail());
            ps.setString(4, dp.getPassword());
            ps.setLong(5, dp.getPhone());

            int rowsInserted = ps.executeUpdate();
            ps.close();

            if (rowsInserted > 0) {
                System.out.println("Delivery Person inserted successfully!");
                return dp;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null; 
    }


    public DeliveryPerson getDeliveryPersonByEmailDao(String email) {
        String query = "SELECT * FROM deliveryperson WHERE email = ?";

        try {
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();
            DeliveryPerson dp = null;

            if (rs.next()) {
                dp = new DeliveryPerson();
                dp.setId(rs.getInt("id"));
                dp.setName(rs.getString("name"));
                dp.setEmail(rs.getString("email"));
                dp.setPassword(rs.getString("password"));
                dp.setPhone(rs.getLong("phone"));
            }

            rs.close();
            ps.close();

            return dp;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }
}
