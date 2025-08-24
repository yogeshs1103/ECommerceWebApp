<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>ECommerceWebApp - Login</title>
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
      max-width: 400px;
      margin: 50px auto;
      background: #fff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    }
    h3 {
      text-align: center;
      margin-bottom: 24px;
      color: #444;
    }
    label {
      font-weight: bold;
      display: block;
      margin-bottom: 6px;
    }
    input[type="email"],
    input[type="password"] {
      width: 100%;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 8px;
      margin-bottom: 16px;
    }
    .btn {
      display: inline-block;
      padding: 10px 16px;
      border: none;
      background: #007bff;
      color: white;
      font-size: 15px;
      border-radius: 8px;
      cursor: pointer;
      width: 100%;
    }
    .btn:hover {
      background: #0056b3;
    }
    p {
      text-align: center;
      margin-top: 16px;
    }
    p a {
      color: #007bff;
      text-decoration: none;
    }
    p a:hover {
      text-decoration: underline;
    }
    .admin-link {
      text-align: center;
      margin-top: 12px;
      font-size: 14px;
    }
    .admin-link a {
      color: #28a745;
      text-decoration: none;
      font-weight: 500;
    }
    .admin-link a:hover {
      text-decoration: underline;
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
  <h3>User Login</h3>
  <form method="post" action="UserLogin">
    <label>Email</label>
    <input type="email" name="email" required/>

    <label>Password</label>
    <input type="password" name="password" required/>

    <button class="btn" type="submit">Login</button>
  </form>
  
  <div class="admin-link">
    <a href="adminLogin.jsp">Login as Admin</a>
  </div>

  <p>Don't have an account? <a href="register.jsp">Create one</a></p>
</div>
</body>
</html>
