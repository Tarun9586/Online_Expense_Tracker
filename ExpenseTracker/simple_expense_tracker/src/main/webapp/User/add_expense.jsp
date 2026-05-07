<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false" %>
<%@ page import="com.dao.BudgetDao, com.dao.ExpenseDao" %>
<%@ page import="com.entity.Budget, com.entity.Expense, com.entity.User" %>
<%@ page import="com.db.HibernateUtil" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Add Expense</title>
	<%@ include file="../component/all_css.jsp" %>

	<style>
		body {
			background-color: #e0f7fa;
			margin: 0;
			padding-top: 100px;
			font-family: Arial, sans-serif;
		}
		header {
			color: #fff;
			background-color: #00796b;
			padding: 10px 20px;
			display: flex;
			justify-content: space-between;
			align-items: center;
			position: fixed;
			top: 50px;
			width: 100%;
			z-index: 999;
		}
		header h1 {
			margin: 0;
			font-size: 30px;
		}
		#msg {
			text-align: center;
			color: green;
			font-weight: bold;
		}
		#add {
			max-width: 450px;
			margin: 30px auto;
			background-color: white;
			padding: 20px;
			border-radius: 10px;
			box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
		}
		.contents {
			display: flex;
			flex-direction: column;
			gap: 15px;
		}
		label {
			font-weight: bold;
		}
		input[type="text"], input[type="date"], input[type="time"], input[type="number"] {
			padding: 8px;
			border: 1px solid #ccc;
			border-radius: 5px;
			width: 100%;
		}
		#btn {
			text-align: center;
		}
		button {
			padding: 10px 20px;
			background-color: #00796b;
			color: white;
			border: none;
			border-radius: 6px;
			cursor: pointer;
		}
		button:hover {
			background-color: #00695c;
		}
		.dropdown {
			position: relative;
			display: inline-block;
		}
		.dropbtn {
			background-color: #004d40;
			color: white;
			padding: 10px 20px;
			font-size: 14px;
			border: none;
			border-radius: 6px;
			cursor: pointer;
		}
		.dropdown-content {
			display: none;
			position: absolute;
			right: 0;
			background-color: white;
			min-width: 150px;
			box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
			z-index: 1;
			border-radius: 6px;
		}
		.dropdown-content a {
			color: #333;
			padding: 10px 16px;
			text-decoration: none;
			display: block;
			font-size: 14px;
		}
		.dropdown-content a:hover {
			background-color: #f1f1f1;
		}
		.dropdown:hover .dropdown-content {
			display: block;
		}
		.dropdown:hover .dropbtn {
			background-color: #00695c;
		}
	</style>
</head>
<body>

	<!-- Redirect if not logged in -->
	<c:if test="${empty loginUser}">
		<c:redirect url="../login.jsp"/>
	</c:if>

	<%@ include file="../component/navbar.jsp" %>

<%
User user = (User) session.getAttribute("loginUser");

if (user == null) {
	response.sendRedirect("../login.jsp");
	return;
}

BudgetDao dao = new BudgetDao(HibernateUtil.getSessionFactory());
Budget budget = dao.getBudgetByUser(user);


// 🚫 Redirect if no budget is set
if (budget == null) {
	session.setAttribute("msg", "Please set your budget before adding expenses.");
	response.sendRedirect("home.jsp");
	return;
}

ExpenseDao exDao = new ExpenseDao(HibernateUtil.getSessionFactory());
List<Expense> expenses = exDao.getALLExpenseByUser(user);

int totalExpense = 0;
int budgetAmount = 0;
int remainingBudget = 0;

if (budget != null && expenses != null) {
	for (Expense e : expenses) {
		try {
			totalExpense += Integer.parseInt(e.getPrice());
		} catch (Exception ex) {}
	}
	try {
		budgetAmount = Integer.parseInt(budget.getAmount());
		remainingBudget = budgetAmount - totalExpense;
	} catch (Exception ex) {}
}

String budgetStatusColor = (remainingBudget < 0) ? "red" : "green";
%>

	<!-- Header -->
	<header>
		<h1><strong>ADD EXPENSE</strong></h1>
		<div class="dropdown">
			<button class="dropbtn">Budget</button>
			<div class="dropdown-content">
				<a href="modify_budget.jsp">Modify Budget</a>
			</div>
		</div>
	</header>

	<!-- Message -->
	<div id="msg" style="margin:10px;">
		<c:if test="${not empty msg}">
			<p>${msg}</p>
			<c:remove var="msg" />
		</c:if>
	</div>

	<!-- Budget Info -->
	<div style="text-align:center;">
		<h3 style="margin:5px;">Your Budget: ₹<%= budget.getAmount() %></h3>
		<h4 style="color:<%= budgetStatusColor %>;">Remaining Budget: ₹<%= remainingBudget %></h4>
	</div>

	<!-- Form -->
	<div id="add">
		<form action="../saveExpense" method="post" onsubmit="return confirmBudget();">
			<div class="contents">
				<label>Title:</label>
				<input type="text" name="title" required>

				<label>Date:</label>
				<input type="date" name="date" required>

				<label>Time:</label>
				<input type="time" name="time" required>

				<label>Description:</label>
				<input type="text" name="description" required>

				<label>Price:</label>
				<input type="number" name="price" min="1" required>
			</div>
			<div id="btn" style="margin:10px;">
				<button type="submit">ADD</button>
			</div>
		</form>
	</div>

	<!-- Confirm Box Script -->
	<script>
	function confirmBudget() {
		const remaining = <%= (budget != null) ? remainingBudget : 0 %>;
		const priceInput = document.querySelector('input[name="price"]');
		const newPrice = parseInt(priceInput.value);

		if (isNaN(newPrice)) {
			alert("❌ Please enter a valid number in the price field.");
			return false;
		}

		if (newPrice > remaining && remaining !== 0) {
			return confirm("⚠️ This expense exceeds your remaining budget (₹" + remaining + ").\nAre you sure you want to add it?");
		}

		return true;
	}
	</script>

</body>
</html>
