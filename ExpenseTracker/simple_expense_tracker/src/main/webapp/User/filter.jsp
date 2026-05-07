<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Apply Filter</title>
<style>
header {
	text-align: center;
	background-color: #00796b;
	color: white;
	padding: 10px;
}

body {
	background-color: #e0f7fa;
	font-family: Arial, sans-serif;
}

#date {
	text-align: center;
	margin: 20px auto;
	border-radius: 12px;
	background-color: white;
	padding: 20px;
	max-width: 300px;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
	font-size: 20px;
}

input[type="date"] {
	padding: 10px;
	max-width: 200px;
	font-size: 16px;
	margin-top: 5px;
	margin-bottom: 10px;
}

button {
	padding: 10px 20px;
	font-size: 16px;
	background-color: #00796b;
	color: white;
	border: none;
	border-radius: 6px;
	cursor: pointer;
}

button:hover {
	background-color: #00695c;
}
</style>
</head>
<body>

	<header>
		<h1>Apply Filter</h1>
	</header>

	<!-- Filter Form -->
	<div id="date">
		<form method="get" action="dashboard.jsp">
			<label>From:</label> <input type="date" name="fromDate"
				value="<%= request.getParameter("fromDate") != null ? request.getParameter("fromDate") : "" %>"><br>

			<label>To:</label> <input type="date" name="toDate"
				value="<%= request.getParameter("toDate") != null ? request.getParameter("toDate") : "" %>"><br>

			<div style="text-align: center;">
				<button type="submit">Submit</button>
			</div>
		</form>
	</div>

</body>
</html>
