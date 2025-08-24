
package com.ecommerce.servlet;

import com.ecommerce.dao.AdminDAO;
import com.ecommerce.model.Admin;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AdminRegister")
public class AdminRegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Admin a = new Admin();
        a.setName(name);
        a.setEmail(email);
        a.setPassword(password);

        try {
            boolean ok = new AdminDAO().register(a);
            if (ok) response.sendRedirect("adminLogin.jsp?msg=registered");
            else response.sendRedirect("adminRegister.jsp?error=1");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminRegister.jsp?error=1");
        }
    }
}
