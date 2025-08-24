<%@ page session="true" %>
<%@ page import="java.sql.*,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Update Product - ECommerceWebApp</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; }
    nav a { margin-right: 12px; }
    .form-container { max-width: 400px; margin: auto; background: #f9f9f9; padding: 20px; border-radius: 10px; box-shadow: 0px 2px 6px rgba(0,0,0,0.1); }
    .form-container h3 { margin-bottom: 15px; text-align: center; }
    label { font-weight: bold; }
    input, textarea { width: 100%; padding: 8px; margin: 8px 0; border: 1px solid #ccc; border-radius: 6px; }
    .btn { padding: 8px 12px; border: none; background:#4CAF50; color: #fff; cursor:pointer; border-radius: 8px; }
    .btn-cancel { background: #f44336; }
    .btn:hover { opacity: 0.9; }
  </style>
</head>
<body>
<nav>
  <a href="index.jsp">Home</a>
  <a href="ProductList">Products</a>
  <a href="ViewCart">Cart</a>
  <a href="adminDashboard.jsp">Admin Dashboard</a>
</nav>
<hr/>

<div class="form-container">
<h3>Update Product</h3>
<form method="post" action="UpdateProduct">
  <input type="hidden" name="id" value="<%= request.getParameter("id") %>"/>
  <label>Name</label>
  <input type="text" name="name" value="<%= request.getParameter("name") %>" required/>

  <label>Description</label>
  <textarea name="description" rows="3"><%= request.getParameter("description") %></textarea>

  <label>Price</label>
  <input type="number" name="price" step="0.01" value="<%= request.getParameter("price") %>" required/>

  <label>Image URL</label>
  <input type="url" name="image" value="<%= request.getParameter("image") %>" placeholder="https://..."/>

  <button class="btn" type="submit">Update Product</button>
  <a href="adminDashboard.jsp" class="btn btn-cancel">Cancel</a>
</form>
</div>
</body>
</html>
