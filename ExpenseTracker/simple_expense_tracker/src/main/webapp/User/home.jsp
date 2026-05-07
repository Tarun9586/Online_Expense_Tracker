<%@page import="com.db.HibernateUtil"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.dao.BudgetDao"%>
<%@page import="com.entity.Budget"%>
<%@page import="com.entity.User"%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Expense Tracker</title>
	<%@include file="../component/all_css.jsp"%>

	<style>
		body {
			margin: 0;
			padding: 0;
			height: 100vh;
			background-image: url('https://static.vecteezy.com/system/resources/thumbnails/016/287/458/small_2x/notebooks-pens-watches-and-calculators-on-the-wooden-desk-computational-elements-business-finance-time-expenses-photo.jpg');
			background-repeat: repeat-x;
			background-size: auto 100%;
			animation: moveBg 30s linear infinite;
		}

		@keyframes moveBg {
			0% { background-position: -100% 0; }
			100% { background-position: 100% 0; }
		}

		.content {
			position: relative;
			z-index: 1;
			text-align: center;
			padding: 50px;
			background-color: #e0f7fa;
			margin: 100px auto;
			width: 50%;
			border-radius: 12px;
			color: black;
			box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
		}
	</style>
</head>
<body>

<%@include file="../component/navbar.jsp"%>

<%
User user = (User) session.getAttribute("loginUser");
BudgetDao dao = new BudgetDao(HibernateUtil.getSessionFactory());

Budget budget = null;

if (user != null) {
	budget = dao.getBudgetByUser(user);

	// Handle form submission
	if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("budget") != null && budget == null) {
		String amount = request.getParameter("budget").trim();
		if (!amount.isEmpty()) {
			dao.saveBudget(user, amount);
			budget = dao.getBudgetByUser(user); // refresh
		}
	}
} else {
	response.sendRedirect("../login.jsp");
	return;
}


%>

<div class="content">

<c:if test="${not empty sessionScope.msg}">
    <div style="text-align: center; color: red; font-weight: bold; ">
        ${sessionScope.msg}
    </div>
    <c:remove var="msg" scope="session"/>
</c:if>
	<h1>Welcome to Expense Tracker</h1>
	<p>This is your dashboard. Track your spending and manage your budget efficiently.</p>

	<% if (budget == null) { %>
		<form action="home.jsp" method="post">
			<label>Please enter your budget:</label><br><br>
			<input type="text" name="budget" required>
			<br><br>
			<button type="submit">Set</button>
		</form>
	<% } else { %>
		<p><strong>Your Budget is set to: ₹<%= budget.getAmount() %></strong></p>
	<% } %>
</div>

</body>
</html>
