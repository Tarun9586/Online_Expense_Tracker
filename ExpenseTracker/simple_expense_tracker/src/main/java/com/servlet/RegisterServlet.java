package com.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.HibernateUtil;
import com.entity.User;
import com.dao.UserDao;
@WebServlet("/userRegister")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User u = new User(name, email, password);
   
        UserDao dao=new UserDao(HibernateUtil.getSessionFactory());
        boolean f=dao.saveUser(u);
        
        HttpSession session=req.getSession();
        
        
        if(f)
        {
        	session.setAttribute("msg", "Register Successfully");
//        	System.out.println("Register Successfuly");
        	resp.sendRedirect("register.jsp");
        }
        else
        {
        	session.setAttribute("msg","Something wrong on the server");
//        	System.out.println("Something wrong on server");
         	resp.sendRedirect("register.jsp");
        }
    }
}
