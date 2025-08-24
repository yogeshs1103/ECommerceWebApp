
package com.ecommerce.servlet;

import com.ecommerce.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/AddToCart")
public class AddToCartServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Object uid = request.getSession().getAttribute("userId");
        if (uid == null) {
            response.sendRedirect("login.jsp?error=login_required");
            return;
        }
        int userId = (Integer) uid;
        int productId = Integer.parseInt(request.getParameter("productId"));

        String upsert = "INSERT INTO cart(user_id,product_id,quantity) VALUES(?,?,1) " +
                        "ON DUPLICATE KEY UPDATE quantity = quantity + 1";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(upsert)) {
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ps.executeUpdate();
            response.sendRedirect("ViewCart");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=cart");
        }
    }
}
