<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>ECommerceWebApp - Home</title>
  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      padding: 0;
      background: #f4f6f8;
      color: #333;
    }
    nav {
      background: #fff;
      padding: 14px 24px;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
    }
    nav a {
      margin-right: 18px;
      text-decoration: none;
      color: #007bff;
      font-weight: 500;
    }
    nav a:hover {
      text-decoration: underline;
    }
    .right {
      float: right;
      font-size: 14px;
    }
    .container {
      max-width: 900px;
      margin: 40px auto;
      background: #fff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
      text-align: center;
    }
    h2 {
      color: #444;
      margin-bottom: 20px;
    }
    .products {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      gap: 20px;
      margin: 20px 0;
    }
    .product {
      width: 200px;
      background: #f9f9f9;
      border: 1px solid #ddd;
      border-radius: 10px;
      padding: 15px;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }
    .product img {
      max-width: 100%;
      border-radius: 8px;
    }
    .product-name {
      font-weight: bold;
      margin-top: 10px;
      color: #333;
    }
    .buttons {
      margin-top: 30px;
    }
    .btn {
      display: inline-block;
      padding: 12px 20px;
      margin: 10px;
      border: none;
      background: #007bff;
      color: white;
      font-size: 16px;
      border-radius: 8px;
      cursor: pointer;
      text-decoration: none;
    }
    .btn:hover {
      background: #0056b3;
    }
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
    <span class="right"><a href="login.jsp">Login</a> | <a href="register.jsp">Register</a></span>
  <% } else { %>
    <span class="right">Hello, <%= session.getAttribute("userName") %> | <a href="Logout">Logout</a></span>
  <% } %>
</nav>

<div class="container">
  <h2>Welcome to the E-Commerce Website</h2>
  <p>Explore our latest products and enjoy a seamless shopping experience.</p>

  <div class="products">
    <div class="product">
      <img src="https://images.meesho.com/images/marketing/1744635521751.webp" alt="Product 1">
      <div class="product-name">Electronics</div>
    </div>
    <div class="product">
      <img src="https://images.meesho.com/images/marketing/1744635464683.webp" alt="Product 2">
      <div class="product-name">Smart Phones</div>
    </div>
    <div class="product">
      <img src="https://images.meesho.com/images/marketing/1744635402151.webp" alt="Product 3">
      <div class="product-name">Bags</div>
    </div>
    <div class="product">
      <img src="https://images.meesho.com/images/marketing/1744635614888.webp" alt="Product 3">
      <div class="product-name">FootWear</div>
    </div>
    <div class="product">
      <img src="https://images.meesho.com/images/marketing/1744635646070.webp" alt="Product 3">
      <div class="product-name">Books</div>
    </div>
    <div class="product">
      <img src="https://images.meesho.com/images/marketing/1744635542873.webp" alt="Product 3">
      <div class="product-name">Personal Care</div>
    </div>
  </div>

  <div class="buttons">
    <a href="login.jsp" class="btn">Login</a>
    <a href="register.jsp" class="btn">Register</a>
  </div>
</div>
</body>
</html>
