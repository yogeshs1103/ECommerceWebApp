
package com.ecommerce.servlet;

import com.ecommerce.dao.AdminDAO;
import com.ecommerce.model.Admin;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AdminLogin")
public class AdminLoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Admin a = new AdminDAO().login(email, password);
            System.out.println(a);
            if (a != null) {
                HttpSession session = request.getSession(true);
                session.setAttribute("userId", a.getId());
                session.setAttribute("userName", a.getName());
                session.setAttribute("isAdmin", true);
                response.sendRedirect("adminDashboard.jsp");
            } else {
                response.sendRedirect("adminLogin.jsp?error=1");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminLogin.jsp?error=1");
        }
    }
}

