<%@page import="java.util.Base64"%>
<%@page import="com.cashify.servlet_cashify_project.dao.OldPhoneDao"%>
<%@page import="com.cashify.servlet_cashify_project.dto.OldPhone"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Old Phones List</title>


<style>
body {
	font-family: Arial, sans-serif;
	margin: 20px;
	background: #f9f9f9;
}

h4 {
	margin-bottom: 15px;
	color: #333;
	font-size: 20px;
}

table {
	border-collapse: collapse;
	width: 100%;
	background: #fff;
	box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
	border-radius: 6px;
	overflow: hidden;
}

th, td {
	border: 1px solid #eee;
	padding: 12px;
	text-align: center;
	font-size: 14px;
}

th {
	background-color: #007BFF;
	color: #fff;
	font-weight: 600;
}

tr:nth-child(even) {
	background-color: #f7faff;
}

img {
	max-width: 100px;
	height: auto;
	border-radius: 6px;
	border: 1px solid #ddd;
}

/* ---- Verify Form Styling ---- */
.verify-form {
	display: flex;
	align-items: center;
	gap: 8px;
	justify-content: center;
}

.verify-form select {
	padding: 6px 10px;
	border: 1px solid #ccc;
	border-radius: 4px;
	font-size: 13px;
	background: #fff;
	cursor: pointer;
	transition: border 0.3s;
}

.verify-form select:focus {
	border-color: #007BFF;
	outline: none;
}

.verify-form input[type="submit"] {
	padding: 6px 12px;
	border: none;
	border-radius: 4px;
	background: #28a745;
	color: #fff;
	font-size: 13px;
	cursor: pointer;
	transition: background 0.3s;
}

.verify-form input[type="submit"]:hover {
	background: #218838;
}
/* --- Compact Verify Form --- */
.verify-form {
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 6px;
}

.verify-form select {
	padding: 4px 10px;
	border: none;
	border-radius: 20px;
	font-size: 12px;
	background: #e9ecef;
	color: #333;
	cursor: pointer;
	transition: background 0.3s, transform 0.2s;
}
/* --- Table Styling --- */
table {
	width: 100%;
	border-collapse: collapse;
	font-family: Arial, sans-serif;
	background: #fff;
	border-radius: 8px;
	overflow: hidden;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
}

thead th {
	background-color: #007BFF; /* header color */
	color: #fff;
	font-weight: 600;
	padding: 12px;
	text-align: center;
	border-bottom: 2px solid #0056b3;
}

tbody td {
	padding: 10px;
	text-align: center;
	border-bottom: 1px solid #ddd;
	font-size: 14px;
	color: #333;
}

tbody tr:nth-child(even) {
	background-color: #f7faff; /* stripe effect */
}

tbody tr:hover {
	background-color: #e1f0ff; /* hover effect */
	transition: background 0.3s;
}

img {
	max-width: 80px;
	border-radius: 6px;
	border: 1px solid #ddd;
}

.verify-form select:focus {
	outline: none;
	background: #d6e4ff;
}

.verify-form input[type="submit"] {
	padding: 4px 10px;
	border: none;
	border-radius: 20px;
	background: #17a2b8;
	color: #fff;
	font-size: 12px;
	cursor: pointer;
	transition: background 0.3s, transform 0.2s;
}

.verify-form input[type="submit"]:hover {
	background: #138496;
	transform: scale(1.05);
}
</style>

</head>
<body>
	<jsp:include page="admin-navbar.jsp"></jsp:include>
	<h4>User-Product-Details</h4>
	<table border="2">
		<thead>
			<tr>
				<th>ID</th>
				<th>Name</th>
				<th>Email</th>
				<th>Phone</th>
				<th>Brand</th>
				<th>Model</th>
				<th>Storage</th>
				<th>Condition</th>
				<th>Expected Price</th>
				<th>Comments</th>
				<th>Image</th>
				<th>Verification</th>
			</tr>
		</thead>
		<tbody>
			<%
			List<OldPhone> phones = new OldPhoneDao().getAllOldPhones();

			if (!phones.isEmpty()) {
				for (OldPhone phone : phones) {
			%>
			<tr>
				<td><%=phone.getId()%></td>
				<td><%=phone.getName()%></td>
				<td><%=phone.getEmail()%></td>
				<td><%=phone.getPhone()%></td>
				<td><%=phone.getBrand()%></td>
				<td><%=phone.getModel()%></td>
				<td><%=phone.getStorage()%></td>
				<td><%=phone.getCondition()%></td>
				<td><%=phone.getExpectedprice()%></td>
				<td><%=phone.getComments()%></td>
				<td>
					<%
					byte[] imageBytes = phone.getImage();
					if (imageBytes != null && imageBytes.length > 0) {
						String base64Image = Base64.getEncoder().encodeToString(imageBytes);
					%> <img src="data:image/jpeg;base64,<%=base64Image%>"
					alt="Phone Image" /> <%
 } else {
 %> No Image <%
 }
 %>
				</td>
				<td>
					<form class="verify-form" method="post" action="verifyOldPhone">
						<input type="hidden" name="id" value="<%=phone.getId()%>" /> <select
							name="verification">
							<option value="Yes"
								<%="Yes".equals(phone.getVerification()) ? "selected" : ""%>>Yes</option>
							<option value="No"
								<%="No".equals(phone.getVerification()) ? "selected" : ""%>>No</option>
						</select> <input type="submit" name="action" value="Update" /> 
						
						<input type="submit" name="action" value="Delete"
							style="background: #dc3545; color: white;" />
					</form>

				</td>
			</tr>
			<%
			}
			} else {
			%>
			<tr>
				<td colspan="12">No records found.</td>
			</tr>
			<%
			}
			%>
		</tbody>
	</table>
		<jsp:include page="footer.jsp"></jsp:include>
	

</body>
</html>