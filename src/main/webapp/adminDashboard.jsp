<%@ page session="true" %>
<%@ page import="java.util.*, com.ecommerce.model.Product" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard - ECommerceWebApp</title>
  <style>
    body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; padding: 0; background: #f9f9f9; color: #333; }
    nav { background: #2c3e50; padding: 15px; color: white; }
    nav a { color: white; margin-right: 15px; text-decoration: none; font-weight: 500; }
    nav a:hover { text-decoration: underline; }
    .container { width: 90%; max-width: 1000px; margin: 30px auto; background: #fff; padding: 25px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
    h3 { color: #2c3e50; margin-bottom: 10px; }
    h4 { color: #34495e; margin-top: 25px; }
    label { font-weight: 600; display: block; margin-bottom: 5px; }
    input, textarea { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 6px; margin-bottom: 15px; font-size: 14px; }
    button { background: #3498db; color: white; border: none; padding: 12px 18px; border-radius: 8px; font-size: 15px; cursor: pointer; transition: background 0.3s; }
    button:hover { background: #2980b9; }
    .btn-secondary { background: #bdc3c7; color: #2c3e50; padding: 10px 16px; display: inline-block; border-radius: 8px; text-decoration: none; }
    .btn-secondary:hover { background: #95a5a6; color: white; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th, td { border: 1px solid #ddd; padding: 10px; text-align: center; }
    th { background: #ecf0f1; }
    img { max-width: 80px; border-radius: 6px; }
  </style>
</head>
<body>
<nav>
  <a href="index.jsp">Home</a>
  <a href="ProductList">Products</a>
  <a href="ViewCart">Cart</a>
  <% Boolean isAdmin = (Boolean) session.getAttribute("isAdmin"); %>
  <% if (isAdmin != null && isAdmin) { %>
    <a href="adminDashboard.jsp">Admin Dashboard</a>
  <% } %>
  <% if (session.getAttribute("userId") == null) { %>
    <span style="float:right;"><a href="login.jsp">Login</a> | <a href="register.jsp">Register</a></span>
  <% } else { %>
    <span style="float:right;">Hello, <%= session.getAttribute("userName") %> | <a href="Logout">Logout</a></span>
  <% } %>
</nav>

<%
 Boolean isAdminX = (Boolean) session.getAttribute("isAdmin");
 if (isAdminX == null || !isAdminX) {
   response.sendRedirect("adminLogin.jsp?error=unauthorized");
   return;
 }
%>

<div class="container">
  <h3>Admin Dashboard</h3>

  <!-- Add Product Section -->
  <h4>Add New Product</h4>
  <form method="post" action="AddProduct">
    <label for="name">Product Name</label>
    <input type="text" id="name" name="name" required/>

    <label for="description">Description</label>
    <textarea id="description" name="description" rows="4"></textarea>

    <label for="price">Price</label>
    <input type="number" id="price" name="price" step="0.01" required/>

    <label for="image">Image URL</label>
    <input type="url" id="image" name="image" placeholder="https://..."/>

    <button type="submit">Add Product</button>
  </form>

  <hr>

  <!-- Existing Products Section -->
  <h4>Manage Products</h4>
  <%
    List<Product> productList = (List<Product>) request.getAttribute("productList");
    if (productList == null) {
        // Fetch products from database if not already available
        com.ecommerce.dao.ProductDAO dao = new com.ecommerce.dao.ProductDAO();
        productList = dao.listAll();
    }
  %>

  <table>
    <tr>
      <th>ID</th>
      <th>Image</th>
      <th>Name</th>
      <th>Description</th>
      <th>Price</th>
      <th>Actions</th>
    </tr>
    <% for (Product product : productList) { %>
      <tr>
        <td><%= product.getId() %></td>
        <td><img src="<%= product.getImage() %>" alt="Product"/></td>
        <td><%= product.getName() %></td>
        <td><%= product.getDescription() %></td>
        <td>$<%= product.getPrice() %></td>
        <td>
          <a href="updateProduct.jsp?id=<%= product.getId() %>&name=<%= product.getName() %>&description=<%= product.getDescription() %>&price=<%= product.getPrice() %>&image=<%= product.getImage() %>">Update</a> |
          <a href="DeleteProduct?id=<%= product.getId() %>" onclick="return confirm('Are you sure you want to delete this product?');">Delete</a>
        </td>
      </tr>
    <% } %>
  </table>
</div>
</body>
</html>
