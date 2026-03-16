<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Lookup</title>
  <style>
    body {
      font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      background: #f5f7fb;
      color: #1a1a1a;
    }

    .container {
      max-width: 520px;
      margin: 64px auto;
      background: #ffffff;
      border: 1px solid #dbe3f0;
      border-radius: 10px;
      padding: 24px;
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.06);
    }

    h1 {
      margin-top: 0;
      font-size: 24px;
    }

    p {
      color: #4a5568;
      margin-bottom: 18px;
    }

    label {
      display: block;
      margin-bottom: 8px;
      font-weight: 600;
    }

    input[type="number"] {
      width: 100%;
      padding: 10px;
      border: 1px solid #cbd5e0;
      border-radius: 8px;
      box-sizing: border-box;
      margin-bottom: 14px;
      font-size: 15px;
    }

    button {
      width: 100%;
      padding: 10px 14px;
      border: 0;
      border-radius: 8px;
      background: #0b5ed7;
      color: #ffffff;
      font-weight: 600;
      cursor: pointer;
    }

    button:hover {
      background: #0a53be;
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
    <h1>Student Lookup</h1>
    <p>Enter a student ID to fetch details from the database.</p>

    <form action="search-student" method="post">
      <label for="studentId">Student ID</label>
      <input id="studentId" name="studentId" type="number" min="1" required>
      <button type="submit">Search</button>
    </form>

    <nav class="links">
      <a href="index.jsp">Home</a>
      <a href="products">Product List Task</a>
      <a href="login.jsp">Simple Login Task</a>
      <a href="users.jsp">User Management</a>
    </nav>
  </main>
</body>
</html>
