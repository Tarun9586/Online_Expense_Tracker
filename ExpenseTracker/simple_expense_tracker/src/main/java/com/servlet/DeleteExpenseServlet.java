package com.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.dao.ExpenseDao;
import com.db.HibernateUtil;

@WebServlet("/deleteExpense")
public class DeleteExpenseServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));

        ExpenseDao dao = new ExpenseDao(HibernateUtil.getSessionFactory());
        boolean f = dao.deleteExpense(id);

        HttpSession session = req.getSession();

        if (f) {
            session.setAttribute("msg", "Expense Deleted Successfully");
            resp.sendRedirect("User/view_expense.jsp");
        } else {
            session.setAttribute("msg", "Something went wrong on the server");
            resp.sendRedirect("User/view_expense.jsp");
        }
    }
}
