<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Register</title>

	<%@ include file="component/all_css.jsp" %>

	<style>
		body {
			background-image: url('https://static.vecteezy.com/system/resources/thumbnails/010/786/532/small_2x/note-book-with-pencil-and-office-equipment-on-desktop-photo.jpg');
			background-repeat: no-repeat;
			background-size: cover;
			background-position: center;
			min-height: 100vh;
			margin: 0;
			font-family: Arial, sans-serif;
		}

		header {
			position: fixed;
			top: 0;
			width: 100%;
			z-index: 1000;
		}

		#components {
			background-color: #e0f7fa;
			border-radius: 15px;
			box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
			width: 90%;
			max-width: 500px;
			margin: 120px auto 30px auto;
			padding: 30px 40px;
			text-align: center;
		}

		h1 {
			margin-bottom: 25px;
			color: #00796b;
		}

		label {
			display: block;
			margin: 15px 0 5px;
			font-weight: bold;
			text-align: left;
		}

		input[type="text"],
		input[type="email"],
		input[type="password"] {
			width: 100%;
			padding: 10px;
			border: 1px solid #ccc;
			border-radius: 10px;
			font-size: 16px;
		}

		.msg {
			color: green;
			text-align: center;
			font-weight: bold;
			margin-bottom: 15px;
		}

		#button {
			margin-top: 20px;
		}

		button {
			background-color: #00796b;
			color: white;
			padding: 10px 25px;
			border: none;
			border-radius: 10px;
			font-size: 16px;
			cursor: pointer;
		}

		button:hover {
			background-color: #00695c;
		}

		h3 {
			margin-top: 25px;
			font-size: 15px;
		}

		h3 a {
			color: #00796b;
			text-decoration: none;
			font-weight: bold;
		}

		h3 a:hover {
			text-decoration: underline;
		}
	</style>
</head>

<body>
	<!-- Navbar -->
	<header>
		<%@ include file="component/navbar.jsp" %>
	</header>

	<!-- Registration Form Container -->
	<div id="components">
		
		<!-- ✅ Correctly showing session-based message -->
		<c:if test="${not empty sessionScope.msg}">
			<p class="msg">${sessionScope.msg}</p>
			<c:remove var="msg" scope="session"/>
		</c:if>

		<!-- Registration Form -->
		<form action="userRegister" method="post">
			<h1>Registration Page</h1>

			<label for="name">Enter Name:</label>
			<input type="text" name="name" id="name" required>

			<label for="email">Enter Email:</label>
			<input type="email" name="email" id="email" required>

			<label for="password">Enter Password:</label>
			<input type="password" name="password" id="password" required>

			<div id="button">
				<button type="submit">Register</button>
			</div>
		</form>

		<!-- Link to Login Page -->
		<h3>
			Already a User? <a href="login.jsp">Login</a>
		</h3>
	</div>
</body>
</html>
