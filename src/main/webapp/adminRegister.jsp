<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Registration - ECommerceWebApp</title>
  <style>
    body {
      font-family: 'Segoe UI', Arial, sans-serif;
      margin: 0;
      background: #f4f6f9;
      color: #333;
    }
    nav {
      background: #ffffff;
      padding: 15px 30px;
      border-bottom: 1px solid #ddd;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    nav a {
      text-decoration: none;
      color: #333;
      margin-right: 15px;
      font-weight: 500;
      transition: color 0.3s ease;
    }
    nav a:hover {
      color: #007BFF;
    }
    .container {
      max-width: 400px;
      margin: 50px auto;
      background: #fff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }
    h3 {
      text-align: center;
      margin-bottom: 20px;
      color: #444;
    }
    label {
      font-weight: 500;
      display: block;
      margin-bottom: 6px;
    }
    input[type="text"], input[type="email"], input[type="password"] {
      width: 100%;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 8px;
      margin-bottom: 18px;
      box-sizing: border-box;
      transition: border-color 0.3s ease;
    }
    input:focus {
      border-color: #007BFF;
      outline: none;
    }
    .btn {
      width: 100%;
      padding: 12px;
      border: none;
      border-radius: 8px;
      background: #007BFF;
      color: #fff;
      font-size: 16px;
      font-weight: 600;
      cursor: pointer;
      transition: background 0.3s ease;
    }
    .btn:hover {
      background: #0056b3;
    }
    .footer-text {
      text-align: center;
      margin-top: 15px;
      font-size: 14px;
    }
    .footer-text a {
      color: #007BFF;
      text-decoration: none;
    }
    .footer-text a:hover {
      text-decoration: underline;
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
  <h3>Admin Registration</h3>
  <form method="post" action="AdminRegister">
    <label>Name</label>
    <input type="text" name="name" required/>

    <label>Email</label>
    <input type="email" name="email" required/>

    <label>Password</label>
    <input type="password" name="password" required/>

    <button class="btn" type="submit">Register</button>
  </form>
  <div class="footer-text">
    Already an admin? <a href="adminLogin.jsp">Login here</a>
  </div>
</div>
</body>
</html>
