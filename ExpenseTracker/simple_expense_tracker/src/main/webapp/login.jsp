<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Login Page</title>
	<%@ include file="component/all_css.jsp" %>

	<style>
		body {
			background-image: url('https://img.freepik.com/premium-photo/expense-tracker-isolated-white-background-financial-planning-budgeting-money-management-perf_980716-173188.jpg?w=2000');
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
			max-width: 450px;
			margin: 120px auto 30px auto;
			padding: 30px 40px;
			text-align: center;
		}

		h1 {
			margin-bottom: 30px;
			color: #00796b;
		}

		label {
			display: block;
			margin: 15px 0 5px;
			font-weight: bold;
			text-align: left;
		}

		input[type="email"],
		input[type="password"] {
			width: 100%;
			padding: 10px;
			border: 1px solid #ccc;
			border-radius: 10px;
			font-size: 16px;
		}

		#submit {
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

		.msg {
			color: red;
			font-weight: bold;
			margin-bottom: 15px;
		}

		h3 {
			margin-top: 30px;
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

	<!-- Login Form Card -->
	<div id="components">
		<!-- Show error/success message if exists -->
		<c:if test="${not empty msg}">
			<p class="msg">${msg}</p>
			<c:remove var="msg" />
		</c:if>

		<!-- Login Form -->
		<form action="login" method="post">
			<h1>Login Page</h1>

			<label for="email">Enter the Email ID:</label>
			<input type="email" name="email" id="email" required>

			<label for="password">Enter the Password:</label>
			<input type="password" name="password" id="password" required>

			<div id="submit">
				<button type="submit">Log In</button>
			</div>
		</form>

		<!-- Register Redirect -->
		<h3>
			Don't have an account? 
			<a href="register.jsp">Register</a>
		</h3>
	</div>
</body>
</html>
