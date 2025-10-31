<%@page import="java.util.Base64"%>
<%@page import="com.cashify.servlet_cashify_project.dto.OldPhone"%>
<%@page import="com.cashify.servlet_cashify_project.dao.OldPhoneDao"%>
<%@page import="com.cashify.servlet_cashify_project.dto.CartItems"%>
<%@page import="java.util.List"%>
<%@page import="com.cashify.servlet_cashify_project.dao.CartItemDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Cart</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f8f9fa;
    margin: 0;
    padding: 0;
}

/* Cart container */
.cart-container {
    width: 90%;
    max-width: 1000px;
    margin: 40px auto;
    background: #fff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.cart-container h2 {
    text-align: center;
    margin-bottom: 30px;
    font-size: 26px;
    color: #333;
}

/* Each cart item */
.cart-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    border-bottom: 1px solid #eee;
    padding: 20px 0;
    flex-wrap: wrap;
}

.cart-item:last-child {
    border-bottom: none;
}

.cart-item img {
    width: 110px;
    height: auto;
    border-radius: 8px;
    object-fit: cover;
}

.item-info {
    flex: 1;
    margin-left: 20px;
    min-width: 200px;
}

.item-info h4 {
    margin: 5px 0;
    color: #333;
}

.item-info p {
    color: #666;
    font-weight: 500;
}

/* Action buttons (quantity, delete) */
.item-actions {
    display: flex;
    align-items: center;
    gap: 8px;
    flex-wrap: wrap;
    margin-top: 10px;
}

.item-actions form {
    display: inline;
}

.item-actions button {
    border: none;
    background-color: #007bff;
    color: white;
    padding: 6px 10px;
    border-radius: 5px;
    font-size: 16px;
    cursor: pointer;
    transition: all 0.2s;
}

.item-actions button:hover {
    background-color: #0056b3;
}

.item-actions span {
    font-weight: bold;
    color: #333;
}

/* Delete button */
.item-actions button[value="delete"] {
    background-color: #dc3545;
}

.item-actions button[value="delete"]:hover {
    background-color: #b52a38;
}

/* Buy Now */
form[action="buyNow"] {
    text-align: center;
    margin-top: 25px;
}

form[action="buyNow"] input[type="submit"] {
    background-color: #28a745;
    color: white;
    border: none;
    padding: 12px 25px;
    border-radius: 8px;
    cursor: pointer;
    font-size: 16px;
    font-weight: bold;
    transition: 0.3s;
}

form[action="buyNow"] input[type="submit"]:hover {
    background-color: #218838;
}

/* Responsive */
@media (max-width: 768px) {
    .cart-item {
        flex-direction: column;
        align-items: center;
        text-align: center;
    }

    .item-info {
        margin-left: 0;
        margin-top: 10px;
    }

    .item-actions {
        justify-content: center;
        margin-top: 15px;
    }
}
</style>
</head>
<body>
	<jsp:include page="user-navbar.jsp"></jsp:include>
    <div class="cart-container">
        <h2>Your Cart </h2>

        <%
        OldPhoneDao dao = new OldPhoneDao();
        List<CartItems> cartItems = new CartItemDao().getAllCartItemsDetails();

        if (cartItems == null || cartItems.isEmpty()) {
        %>
            <p style="text-align:center; font-size:18px; color:#777;">Your cart is empty.</p>
        <%
        } else {
            for (CartItems items : cartItems) {
                OldPhone oldPhone = dao.getOldPhoneByIdDao(items.getProductid());
        %>
            <div class="cart-item">
                <img src="data:image/png;base64,<%=Base64.getEncoder().encodeToString(oldPhone.getImage())%>" alt="Product Image" />

                <div class="item-info">
                    <h4><%=oldPhone.getBrand()%></h4>
                    <h4><%=oldPhone.getModel()%></h4>
                    <p>Price: &#8377;<%=items.getPrice()%></p>
                    
                </div>

                <div class="item-actions">
                    <form action="updateCartItems" method="post">
                        <input type="hidden" name="itemsId" value="<%=items.getItemsid()%>" />
                        <button name="action" value="decrease">-</button>
                    </form>

                    <span>Qty: <%=items.getQuantity()%></span>

                    <form action="updateCartItems" method="post">
                        <input type="hidden" name="itemsId" value="<%=items.getItemsid()%>" />
                        <button name="action" value="increase">+</button>
                    </form>

                    <form action="updateCartItems" method="post">
                        <input type="hidden" name="itemsId" value="<%=items.getItemsid()%>" />
                        <button name="action" value="delete">Delete</button>
                    </form>
                </div>
            </div>
        <%
            }
        }
        %>

        <form action="buyNow" method="post">
            <input type="submit" value="Buy Now 🛒">
        </form>
    </div>
    <jsp:include page="footer.jsp" />
    
</body>
</html>
