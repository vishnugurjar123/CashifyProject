package com.cashify.servlet_cashify_project.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import com.cashify.servlet_cashify_project.connection.CashifyConnection;
import com.cashify.servlet_cashify_project.dto.Cart;
import com.cashify.servlet_cashify_project.dto.CartItems;

public class CartItemDao {

	Connection connection = CashifyConnection.getCashifyConnection();

	// Save or create cart
	public Cart saveProductIntoCartDao(Cart cart) {
		try {
			String cartInsertQuery = "INSERT INTO cart(userid, status, created_at) VALUES (?, ?, NOW())";
			PreparedStatement ps = connection.prepareStatement(cartInsertQuery);

			ps.setInt(1, cart.getUserId());
			ps.setString(2, cart.getStatus());

			return ps.executeUpdate() != 0 ? cart : null;

		} catch (SQLException e) {
			e.printStackTrace();
			return null;
		}
	}

	// Get cart by userId
	public Cart getCartDetails(int userId) {
		try {
			String query = "SELECT * FROM cart WHERE userid = ? AND status = 'pending'";
			PreparedStatement ps = connection.prepareStatement(query);
			ps.setInt(1, userId);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				Cart cart = new Cart();
				cart.setId(rs.getInt("id"));
				cart.setUserId(rs.getInt("userid"));

				return cart;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}

	// Save cart items
	public CartItems saveCartItemsDao(CartItems cartItems) {
		try {
			String query = "INSERT INTO cart_items(productid, cartid, quantity, date_times, price) VALUES (?, ?, ?, NOW(), ?)";
			PreparedStatement ps = connection.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);
			ps.setInt(1, cartItems.getProductid());
			ps.setInt(2, cartItems.getCartid());
			ps.setInt(3, cartItems.getQuantity());
			ps.setDouble(4, cartItems.getPrice());

			int affectedRows = ps.executeUpdate();
			if (affectedRows == 0)
				return null;

			ResultSet generatedKeys = ps.getGeneratedKeys();
			if (generatedKeys.next()) {
				cartItems.setItemsid(generatedKeys.getInt(1));
			}
			return cartItems;
		} catch (SQLException e) {
			e.printStackTrace();
			return null;
		}
	}

	// Get all cart items
	public List<CartItems> getAllCartItemsDetails() {
		List<CartItems> cartItemsList = new ArrayList<>();
		try {
			String query = "SELECT * FROM cart_items";
			PreparedStatement ps = connection.prepareStatement(query);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				CartItems cartItem = new CartItems();
				cartItem.setItemsid(rs.getInt("id"));
				cartItem.setCartid(rs.getInt("cartid"));
				cartItem.setProductid(rs.getInt("productid"));
				cartItem.setQuantity(rs.getInt("quantity"));
				cartItem.setPrice(rs.getDouble("price"));
				cartItemsList.add(cartItem);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return cartItemsList;
	}

	// Update quantity and price
	public boolean updateCartItemsQuantityAndPriceDao(int quantity, double price, int itemsId) {
		try {
			String query = "UPDATE cart_items SET quantity = ?, price = ? WHERE id = ?";
			PreparedStatement ps = connection.prepareStatement(query);
			ps.setInt(1, quantity);
			ps.setDouble(2, price);
			ps.setInt(3, itemsId);
			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	// Get cart item by ID
	public CartItems getCartItemsByItemsIdDao(int cartItemsId) {
		try {
			String query = "SELECT * FROM cart_items WHERE id = ?";
			PreparedStatement ps = connection.prepareStatement(query);
			ps.setInt(1, cartItemsId);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				CartItems cartItem = new CartItems();
				cartItem.setItemsid(rs.getInt("id"));
				cartItem.setCartid(rs.getInt("cartid"));
				cartItem.setProductid(rs.getInt("productid"));
				cartItem.setQuantity(rs.getInt("quantity"));
				cartItem.setPrice(rs.getDouble("price"));
				return cartItem;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}

	public boolean deleteCartItemByIdDao(int id) {
		try {
		String sql = "DELETE FROM cart_items WHERE id = ?";
		PreparedStatement ps = connection.prepareStatement(sql);
			ps.setInt(1, id);
			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

}
