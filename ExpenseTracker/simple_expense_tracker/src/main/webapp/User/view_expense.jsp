<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="com.entity.User,com.dao.ExpenseDao,com.entity.Expense,java.util.List,com.db.HibernateUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Expenses</title>
<%@ include file="../component/all_css.jsp"%>
<style>
#expense {
	max-width: 900px;
	margin: 40px auto;
	padding: 20px;
	background-color: white;
	border-radius: 12px;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
}

body {
	background-color: #e0f7fa;
	padding-top: 50px;
}

header {
	text-align: center;
	background-color: #00796b;
	padding: 10px;
}

header h1 {
	color: #ffffff;
	margin: 0;
	font-size:30px;
}

#msg {
	text-align: center;
}

#charts {
	display: flex;
	align-items: center;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
	border-radius: 12px;
	background-color: black;
	padding: 20px;
	margin: 40px auto;
	max-width: 900px;
}
</style>
</head>
<body>
	<c:if test="${ empty loginUser}">
		<c:redirect url="../login.jsp"></c:redirect>
	</c:if>
	<%@ include file="../component/navbar.jsp"%>
	<header>
		<h1>ALL EXPENSES</h1>
	</header>
	<div id="msg">
		<c:if test="${not empty msg}">
			<p class="msg">${msg}</p>
			<c:remove var="msg" />
		</c:if>
	</div>


	<div id="expense">
		<table class="table">
			<thead>
				<tr>
					<th>Title</th>
					<th>Description</th>
					<th>Date</th>
					<th>Time</th>
					<th>Price</th>
					<th>Action</th>
				</tr>
			</thead>
			<tbody>
				<%
      User user = (User) session.getAttribute("loginUser");
      ExpenseDao dao = new ExpenseDao(HibernateUtil.getSessionFactory());
      List<Expense> list = dao.getALLExpenseByUser(user);
      for (Expense ex : list) {
    %>
				<tr>
					<td id="title"><%= ex.getTitle() %></td>
					<td><%= ex.getDescription() %></td>
					<td><%= ex.getDate() %></td>
					<td><%= ex.getTime() %></td>
					<td id="price">₹ <%= ex.getPrice() %></td>
					<td><a href="edit_expense.jsp?id=<%=ex.getId() %>"
						style="color: white; background-color: blue; padding: 5px 10px; border-radius: 4px; text-decoration: none;">Edit</a>
						<a href="../deleteExpense?id=<%=ex.getId() %>"
						style="color: white; background-color: red; padding: 5px 10px; border-radius: 4px; text-decoration: none;">Delete</a>

					</td>
				</tr>
				<% } %>
			</tbody>
		</table>
	</div>
</body>
</html>
