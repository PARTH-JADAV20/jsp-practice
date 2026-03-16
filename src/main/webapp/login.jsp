<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
  HttpSession currentSession = request.getSession(false);
  if (currentSession != null && currentSession.getAttribute("loggedInUser") != null) {
      response.sendRedirect(request.getContextPath() + "/welcome.jsp");
      return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Simple Login</title>
  <style>
    body {
      font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      background: #f4f7fb;
      color: #1f2937;
    }

    .container {
      max-width: 450px;
      margin: 60px auto;
      background: #fff;
      border: 1px solid #dbe3f0;
      border-radius: 10px;
      padding: 22px;
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.06);
    }

    h1 {
      margin-top: 0;
      margin-bottom: 14px;
    }

    .field {
      margin-bottom: 12px;
    }

    label {
      display: block;
      margin-bottom: 6px;
      font-weight: 600;
    }

    input {
      width: 100%;
      box-sizing: border-box;
      border: 1px solid #cbd5e0;
      border-radius: 8px;
      padding: 10px;
      font-size: 14px;
    }

    button {
      width: 100%;
      border: 0;
      border-radius: 8px;
      padding: 10px;
      background: #0b5ed7;
      color: #fff;
      font-weight: 600;
      cursor: pointer;
    }

    .error {
      color: #b91c1c;
      background: #fee2e2;
      border: 1px solid #fecaca;
      border-radius: 8px;
      padding: 10px;
      margin-bottom: 10px;
    }

    .links {
      margin-top: 14px;
      display: flex;
      gap: 12px;
      flex-wrap: wrap;
    }

    .links a {
      color: #0b5ed7;
      text-decoration: none;
      font-weight: 600;
    }
  </style>
</head>
<body>
  <main class="container">
    <h1>Simple Login</h1>

    <% if (request.getAttribute("error") != null) { %>
      <p class="error"><%= request.getAttribute("error") %></p>
    <% } %>

    <form action="login" method="post">
      <div class="field">
        <label for="username">Username</label>
        <input id="username" name="username" type="text" required>
      </div>

      <div class="field">
        <label for="password">Password</label>
        <input id="password" name="password" type="password" required>
      </div>

      <button type="submit">Login</button>
    </form>

    <div class="links">
      <a href="index.jsp">Home</a>
      <a href="student-lookup.jsp">Student Lookup</a>
      <a href="products">Product List</a>
    </div>
  </main>
</body>
</html>
