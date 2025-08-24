<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>E-Commerce - Products</title>
  <style>
    body {
      font-family: 'Segoe UI', Arial, sans-serif;
      background: #f9fafc;
      margin: 0;
      padding: 0;
      color: #333;
    }
    nav {
      background: #007BFF;
      color: #fff;
      padding: 12px 20px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    nav a {
      color: #fff;
      text-decoration: none;
      margin: 0 10px;
      font-weight: 500;
    }
    nav a:hover { text-decoration: underline; }
    .container {
      padding: 30px;
      max-width: 1200px;
      margin: auto;
    }
    h3 {
      margin-bottom: 20px;
      font-size: 1.8rem;
      color: #222;
      border-bottom: 2px solid #007BFF;
      padding-bottom: 8px;
    }
    .grid {
      display: flex;
      flex-wrap: wrap;
      gap: 20px;
      justify-content: flex-start;
    }
    .card {
      background: #fff;
      border: 1px solid #ddd;
      border-radius: 12px;
      padding: 16px;
      width: 260px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.08);
      transition: transform 0.2s ease-in-out, box-shadow 0.2s ease-in-out;
    }
    .card:hover {
      transform: translateY(-5px);
      box-shadow: 0 6px 15px rgba(0,0,0,0.12);
    }
    .card img {
      border-radius: 8px;
      margin-bottom: 12px;
      max-width: 100%;
    }
    .card h4 {
      margin: 8px 0;
      font-size: 1.1rem;
      color: #222;
    }
    .card p {
      font-size: 0.9rem;
      color: #555;
      margin: 6px 0;
    }
    .price {
      font-size: 1.1rem;
      font-weight: bold;
      color: #28a745;
    }
    .btn {
      display: inline-block;
      padding: 8px 12px;
      border: none;
      background: #007BFF;
      color: #fff;
      border-radius: 8px;
      cursor: pointer;
      font-weight: 500;
      margin-top: 8px;
      transition: background 0.2s;
    }
    .btn:hover {
      background: #0056b3;
    }
    .no-products {
      font-size: 1rem;
      color: #777;
      margin-top: 20px;
    }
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
  <h3>Products</h3>
  <div class="grid">
  <%
      java.util.List<com.ecommerce.model.Product> products =
         (java.util.List<com.ecommerce.model.Product>) request.getAttribute("products");
      if (products != null && !products.isEmpty()) {
          for (com.ecommerce.model.Product p : products) {
  %>
      <div class="card">
        <img src="<%= p.getImage() == null ? "https://via.placeholder.com/240x160" : p.getImage() %>" alt="<%= p.getName() %>"/>
        <h4><%= p.getName() %></h4>
        <p><%= p.getDescription() %></p>
        <p class="price">Rs: <%= p.getPrice() %></p>
        <form method="post" action="AddToCart">
          <input type="hidden" name="productId" value="<%= p.getId() %>" />
          <button class="btn" type="submit">Add to Cart</button>
        </form>
      </div>
  <%      }
     } else { %>
     <p class="no-products">No products available yet.</p>
  <% } %>
  </div>
</div>
</body>
</html>
