<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Admin Login - ECommerceWebApp</title>
  <style>
    body { 
      font-family: Arial, sans-serif; 
      margin: 0; 
      padding: 0; 
      background: #f5f6fa; 
    }
    nav {
      background: #4CAF50; 
      padding: 15px 30px;
      color: white;
    }
    nav a {
      color: white;
      margin-right: 15px;
      text-decoration: none;
      font-weight: 500;
    }
    nav a:hover {
      text-decoration: underline;
    }
    .container {
      max-width: 450px;
      margin: 60px auto;
      background: #fff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }
    h3 {
      text-align: center;
      margin-bottom: 20px;
      color: #333;
    }
    label {
      font-weight: bold;
      display: block;
      margin-bottom: 5px;
      color: #555;
    }
    input[type="email"],
    input[type="password"] {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #ccc;
      border-radius: 8px;
    }
    .btn {
      display: block;
      width: 100%;
      padding: 12px;
      background: #4CAF50;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      cursor: pointer;
      transition: 0.3s;
    }
    .btn:hover {
      background: #45a049;
    }
    p {
      text-align: center;
      margin-top: 15px;
      color: #555;
    }
    p a {
      color: #4CAF50;
      text-decoration: none;
    }
    p a:hover {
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
    <span style="float:right;">
      <a href="login.jsp">Login</a> | <a href="register.jsp">Register</a>
    </span>
  <% } else { %>
    <span style="float:right;">
      Hello, <%= session.getAttribute("userName") %> | <a href="Logout">Logout</a>
    </span>
  <% } %>
</nav>

<div class="container">
  <h3>Admin Login</h3>
  <form method="post" action="AdminLogin">
    <label>Email</label>
    <input type="email" name="email" required/>

    <label>Password</label>
    <input type="password" name="password" required/>

    <button class="btn" type="submit">Login</button>
  </form>
  <p><a href="adminRegister.jsp">Create admin account</a></p>
</div>

</body>
</html>
