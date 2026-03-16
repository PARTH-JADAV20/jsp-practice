<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Result</title>
  <style>
    body {
      font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      background: #f8fafc;
      color: #1f2937;
    }

    .container {
      max-width: 560px;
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

    .error {
      color: #b91c1c;
      background: #fee2e2;
      border: 1px solid #fecaca;
      border-radius: 8px;
      padding: 10px;
    }

    table {
      border-collapse: collapse;
      width: 100%;
      margin-top: 12px;
    }

    th,
    td {
      border: 1px solid #e5e7eb;
      text-align: left;
      padding: 10px;
    }

    th {
      background: #f3f4f6;
    }

    a {
      display: inline-block;
      margin-top: 14px;
      color: #0b5ed7;
      text-decoration: none;
      font-weight: 600;
    }
  </style>
</head>
<body>
  <main class="container">
    <h1>Search Result</h1>

    <% if (request.getAttribute("error") != null) { %>
      <p class="error"><%= request.getAttribute("error") %></p>
    <% } else { %>
      <table>
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Marks</th>
        </tr>
        <tr>
          <td><%= request.getAttribute("studentId") %></td>
          <td><%= request.getAttribute("studentName") %></td>
          <td><%= request.getAttribute("studentMarks") %></td>
        </tr>
      </table>
    <% } %>

    <a href="student-lookup.jsp">Search Another Student</a>
  </main>
</body>
</html>
