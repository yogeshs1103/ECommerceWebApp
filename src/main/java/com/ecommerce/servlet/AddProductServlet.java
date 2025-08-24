
package com.ecommerce.servlet;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/AddProduct")
public class AddProductServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Boolean isAdmin = (Boolean) request.getSession().getAttribute("isAdmin");
        if (isAdmin == null || !isAdmin) {
            response.sendRedirect("adminLogin.jsp?error=unauthorized");
            return;
        }

        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String priceStr = request.getParameter("price");
        String image = request.getParameter("image");

        try {
            Product p = new Product();
            p.setName(name);
            p.setDescription(description);
            p.setPrice(new BigDecimal(priceStr));
            p.setImage(image);

            boolean ok = new ProductDAO().add(p);
            if (ok) response.sendRedirect("adminDashboard.jsp?msg=product_added");
            else response.sendRedirect("adminDashboard.jsp?error=1");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminDashboard.jsp?error=1");
        }
    }
}

