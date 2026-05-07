<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<%@ page
	import="com.entity.Expense, com.dao.ExpenseDao, com.db.HibernateUtil"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Expense</title>
<%@ include file="../component/all_css.jsp"%>
<style>
header {
	text-align: center;
	background-color: #00796b;
}

#add {
	max-width: 400px;
	margin: 20px auto;
	background-color: white;
	padding: 10px 20px;
	border-radius: 8px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

body {
	background-color: #e0f7fa;
	padding-top: 50px;
}

.contents {
	display: flex;
	flex-direction: column;
	gap: 10px;
}

#btn {
	margin: 16px;
	text-align: center;
}

#msg {
	text-align: center;
}
</style>
</head>
<body>

	<c:if test="${empty loginUser}">
		<c:redirect url="../login.jsp" />
	</c:if>

	<%
    int id = Integer.parseInt(request.getParameter("id"));
    ExpenseDao dao = new ExpenseDao(HibernateUtil.getSessionFactory());
    Expense ex = dao.getExpenseById(id);
%>

	<%@ include file="../component/navbar.jsp"%>

	<header>
		<h1 style="color: #ffffff;">Edit Expense</h1>
		<hr>
	</header>
	<div id="msg">
		<c:if test="${not empty msg}">
			<p class="msg">${msg}</p>
			<c:remove var="msg" />
		</c:if>
	</div>
	<div id="add">
		<form action="../updateExpense" method="post">
			<input type="hidden" name="id" value="<%= ex.getId() %>">
			<div class="contents">
				<label>Title: </label> <input type="text" name="title"
					value="<%= ex.getTitle() %>" required> <label>Date:
				</label> <input type="date" name="date" value="<%= ex.getDate() %>" required>

				<label>Time: </label> <input type="time" name="time"
					value="<%= ex.getTime() %>" required> <label>Description:
				</label> <input type="text" name="description"
					value="<%= ex.getDescription() %>" required> <label>Price:
				</label> <input type="text" name="price" value="<%= ex.getPrice() %>"
					required> <input type="hidden" name="id"
					value="<%=ex.getId()%>">
			</div>

			<div id="btn">
				<button type="submit">Update</button>
			</div>
		</form>
	</div>

</body>
</html>
