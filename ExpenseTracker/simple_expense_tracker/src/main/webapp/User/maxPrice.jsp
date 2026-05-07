<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="com.entity.User,com.dao.ExpenseDao,com.entity.Expense,java.util.List,com.db.HibernateUtil,java.util.ArrayList"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Expenses</title>
<%@ include file="../component/all_css.jsp"%>
<style>
body {
	background-color: #e0f7fa;
	padding-top: 110px;
}

header {
	color: #ffffff;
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
	font-size: 25px;
}

header a {
	text-decoration: none;
	color: white;
	font-size: 16px;
	align-items: center;
}

header a:hover {
	color: #ffffff;
	text-decoration: none;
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
	min-width: 100px;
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

#charts {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	gap: 30px;
	padding: 40px;
	max-width: 1200px;
	margin: auto;
}

#expense {
	max-width: 600px;
	flex: 1;
	padding: 10px;
	background-color: white;
	border-radius: 12px;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
}

#pieChart {
	flex: 1;
	height: 370px;
	max-width: 600px;
	border-radius: 20px;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
}

#columnChart {
	width: 100%;
	max-width: 1200px;
	margin: 40px auto;
	border-radius: 20px;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
}
</style>
</head>
<body>

	<%
  User user = (User) session.getAttribute("loginUser");
  ExpenseDao dao = new ExpenseDao(HibernateUtil.getSessionFactory());
  List<Expense> list = dao.getALLExpenseByUser(user);

  String fromDate = request.getParameter("fromDate");
  String toDate = request.getParameter("toDate");

  if (fromDate != null && toDate != null && !fromDate.isEmpty() && !toDate.isEmpty()) {
      List<Expense> filteredList = new ArrayList<>();
      for (Expense e : list) {
          boolean inDateRange = e.getDate().compareTo(fromDate) >= 0 && e.getDate().compareTo(toDate) <= 0;
          
          if (inDateRange) {
              filteredList.add(e);
          }
      }
      list = filteredList;
  } 
    
  
  for (int i = 0; i < list.size() - 1; i++) {
	    for (int j = 0; j < list.size() - 1 - i; j++) {
	        int p1 = Integer.parseInt(list.get(j).getPrice());
	        int p2 = Integer.parseInt(list.get(j + 1).getPrice());

	        if (p1 < p2) { // Sort in descending order
	            Expense temp = list.get(j);
	            list.set(j, list.get(j + 1));
	            list.set(j + 1, temp);
	        }
	    }
	}
  
  Expense maxExpense = list.size() > 0 ? list.get(0) : null;
%>


	<%@ include file="../component/navbar.jsp"%>

	<header>
		<h1>DASHBOARD</h1>
		<div class="dropdown">
			<button class="dropbtn">Filter</button>
			<div class="dropdown-content">
				<a href="filter.jsp" style="color: black;">Using Date</a> <a
					href="maxPrice.jsp" style="color: black;">Maximum Price</a> <a
					href="minPrice.jsp" style="color: black;">Minimum Price</a>
			</div>
		</div>
	</header>

	<div id="charts">
		<div id="expense">
			<%if(maxExpense!=null){ %>
			<h3 style="text-align: center;">Max Price Expense</h3>
			<table class="table">
				<thead>
					<tr>
						<th>Title</th>
						<th>Description</th>
						<th>Date</th>
						<th>Time</th>
						<th>Price</th>
					</tr>
				</thead>
				<tbody>
					<% for (Expense ex : list) { %>
					<tr>
						<td><%= ex.getTitle() %></td>
						<td><%= ex.getDescription() %></td>
						<td><%= ex.getDate() %></td>
						<td><%= ex.getTime() %></td>
						<td>₹ <%= ex.getPrice() %></td>
					</tr>
					<% } %>
				</tbody>
			</table>
		</div>

		<div id="pieChart"></div>
	</div>

	<!-- Column Chart Below -->
	<div id="columnChart"></div>

	<!-- Scripts -->
	<script src="https://canvasjs.com/assets/script/canvasjs.min.js"></script>
	<script type="text/javascript">
  const dataPoints = [
    <% for (Expense ex : list) { %>
      { label: "<%= ex.getTitle() %>", y: <%= ex.getPrice() %> },
    <% } %>
  ];

  if (dataPoints.length > 0) {
    const pieChart = new CanvasJS.Chart("pieChart", {
      animationEnabled: true,
      title: {
        text: "Expense Overview (Pie)"
      },
      data: [{
        type: "pie",
        indexLabel: "{label} - ₹{y} (#percent%)",
        dataPoints: dataPoints
      }]
    });
    pieChart.render();

    const columnChart = new CanvasJS.Chart("columnChart", {
      animationEnabled: true,
      title: {
        text: "Expense Overview (Column)"
      },
      axisY: {
        title: "Amount (₹)",
        includeZero: true
      },
      data: [{
        type: "column",
        dataPoints: dataPoints
      }]
    });
    columnChart.render();
  }
</script>
	<%}else{ %>
	<p style="text-align: center;">No expenses found.</p>
	<%} %>
</body>
</html>
