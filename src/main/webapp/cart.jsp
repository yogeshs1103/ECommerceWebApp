<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Your Cart - ECommerceWebApp</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #f9fafb; color: #333; }
    nav { background: #007BFF; padding: 12px 20px; color: white; display: flex; justify-content: space-between; align-items: center; }
    nav a { color: white; text-decoration: none; margin-right: 15px; font-weight: bold; }
    nav a:hover { text-decoration: underline; }
    .container { max-width: 1000px; margin: 30px auto; background: white; padding: 20px; border-radius: 12px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
    h3 { margin-bottom: 20px; color: #007BFF; }
    table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
    th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
    th { background: #f4f6f8; font-weight: bold; }
    tr:last-child td { border-bottom: none; }
    .btn { display: inline-block; padding: 10px 18px; background: #007BFF; color: white; text-decoration: none; border-radius: 8px; font-weight: bold; transition: background 0.3s; }
    .btn:hover { background: #0056b3; }
    .btn-remove { background: #dc3545; }
    .btn-remove:hover { background: #a71d2a; }
    .empty { text-align: center; font-size: 16px; color: #666; padding: 20px 0; }
  </style>
</head>
<body>

<nav>
  <div>
    <a href="index.jsp">Home</a>
    <a href="ProductList">Products</a>
    <a href="ViewCart">Cart</a>
    <% Boolean isAdmin = (Boolean) session.getAttribute("isAdmin"); %>
    <% if (isAdmin != null && isAdmin) { %>
      <a href="adminDashboard.jsp">Admin Dashboard</a>
    <% } %>
  </div>
  <div>
    <% if (session.getAttribute("userId") == null) { %>
      <a href="login.jsp">Login</a> | <a href="register.jsp">Register</a>
    <% } else { %>
      Hello, <%= session.getAttribute("userName") %> | <a href="Logout">Logout</a>
    <% } %>
  </div>
</nav>

<div class="container">
  <h3>Your Shopping Cart</h3>
  <table>
    <tr>
      <th>Product</th>
      <th>Price</th>
      <th>Quantity</th>
      <th>Total</th>
      <th>Action</th>
    </tr>
    <%
      java.util.List<com.ecommerce.servlet.ViewCartServlet.CartRow> rows =
        (java.util.List<com.ecommerce.servlet.ViewCartServlet.CartRow>) request.getAttribute("cartRows");
      Double grand = (Double) request.getAttribute("grandTotal");
      if (rows != null && !rows.isEmpty()) {
        for (var r : rows) {
    %>
      <tr>
        <td><%= r.name %></td>
        <td>₹ <%= r.price %></td>
        <td><%= r.quantity %></td>
        <td>₹ <%= r.lineTotal %></td>
        <td>
          <a class="btn btn-remove" href="RemoveFromCart?productId=<%= r.productId %>">Remove</a>
        </td>
      </tr>
    <%
        }
      } else {
    %>
      <tr>
        <td colspan="5" class="empty">Your cart is empty.</td>
      </tr>
    <%
      }
    %>
    <tr>
      <th colspan="4" style="text-align: right;">Grand Total</th>
      <th>Rs: <%= grand == null ? 0 : grand %></th>
    </tr>
  </table>

  <a class="btn" href="ProductList">Continue Shopping</a>
</div>

</body>
</html>
