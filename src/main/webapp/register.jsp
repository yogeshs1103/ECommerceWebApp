<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>ECommerceWebApp - Register</title>
  <style>
    body {
      font-family: 'Segoe UI', Tahoma, sans-serif;
      margin: 0;
      background: #f4f6f8;
      color: #333;
    }
    nav {
      background: #007bff;
      padding: 12px 20px;
      color: #fff;
    }
    nav a {
      color: #fff;
      text-decoration: none;
      margin-right: 20px;
      font-weight: 500;
    }
    nav a:hover {
      text-decoration: underline;
    }
    nav .right {
      float: right;
    }
    .container {
      max-width: 500px;
      margin: 50px auto;
      background: #fff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }
    h3 {
      text-align: center;
      margin-bottom: 25px;
      color: #007bff;
    }
    label {
      font-weight: bold;
      display: block;
      margin-bottom: 6px;
    }
    input[type="text"],
    input[type="email"],
    input[type="password"] {
      width: 100%;
      padding: 10px;
      margin-bottom: 18px;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 14px;
    }
    .btn {
      width: 100%;
      padding: 12px;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      cursor: pointer;
    }
    .btn-primary {
      background: #007bff;
      color: #fff;
      transition: background 0.3s;
    }
    .btn-primary:hover {
      background: #0056b3;
    }
    .footer-text {
      text-align: center;
      margin-top: 15px;
      font-size: 14px;
    }
    .footer-text a {
      color: #007bff;
      text-decoration: none;
    }
    .footer-text a:hover {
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
  <a href="adminLogin.jsp">Admin Login</a>
  <a href="adminRegister.jsp">Admin Register</a>
  <% if (session.getAttribute("userId") == null) { %>
    <span class="right"><a href="login.jsp">Login</a> | <a href="register.jsp">Register</a></span>
  <% } else { %>
    <span class="right">Hello, <%= session.getAttribute("userName") %> | <a href="Logout">Logout</a></span>
  <% } %>
</nav>

<div class="container">
  <h3>Create Your Account</h3>
  <form method="post" action="UserRegisterServlet">
    <label>Name</label>
    <input type="text" name="name" placeholder="Enter your full name" required/>

    <label>Email</label>
    <input type="email" name="email" placeholder="Enter your email" required/>

    <label>Password</label>
    <input type="password" name="password" placeholder="Create a strong password" required/>

    <button class="btn btn-primary" type="submit">Register</button>
  </form>
  <div class="footer-text">
    Already have an account? <a href="login.jsp">Login</a>
  </div>
</div>

</body>
</html>
