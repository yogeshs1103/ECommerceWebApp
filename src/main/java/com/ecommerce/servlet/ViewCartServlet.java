
package com.ecommerce.servlet;

import com.ecommerce.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/ViewCart")
public class ViewCartServlet extends HttpServlet {
    public static class CartRow {
        public int productId;
        public String name;
        public double price;
        public int quantity;
        public double lineTotal;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Object uid = request.getSession().getAttribute("userId");
        if (uid == null) {
            response.sendRedirect("login.jsp?error=login_required");
            return;
        }
        int userId = (Integer) uid;

        String sql = "SELECT p.id, p.name, p.price, c.quantity, (p.price * c.quantity) AS line_total " +
                     "FROM cart c JOIN products p ON p.id = c.product_id " +
                     "WHERE c.user_id = ?";
        List<CartRow> rows = new ArrayList<>();
        double grand = 0.0;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CartRow r = new CartRow();
                    r.productId = rs.getInt("id");
                    r.name = rs.getString("name");
                    r.price = rs.getDouble("price");
                    r.quantity = rs.getInt("quantity");
                    r.lineTotal = rs.getDouble("line_total");
                    grand += r.lineTotal;
                    rows.add(r);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("cartRows", rows);
        request.setAttribute("grandTotal", grand);
        RequestDispatcher rd = request.getRequestDispatcher("cart.jsp");
        rd.forward(request, response);
    }
}
