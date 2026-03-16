<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Welcome</title>
  <style>
    body {
      font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      background: #f8fafc;
      color: #1f2937;
    }

    .container {
      max-width: 560px;
      margin: 60px auto;
      background: #fff;
      border: 1px solid #dbe3f0;
      border-radius: 10px;
      padding: 24px;
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.06);
    }

    a {
      color: #0b5ed7;
      text-decoration: none;
      font-weight: 600;
      margin-right: 10px;
    }
  </style>
</head>
<body>
  <%
    HttpSession currentSession = request.getSession(false);
    String loggedInUser = null;
    if (currentSession != null) {
        loggedInUser = (String) currentSession.getAttribute("loggedInUser");
    }

    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
  %>

  <main class="container">
    <h1>Welcome, <%= loggedInUser %>!</h1>
    <p>Login successful. Your session is active.</p>

    <a href="index.jsp">Home</a>
    <a href="logout">Logout</a>
  </main>
</body>
</html>
