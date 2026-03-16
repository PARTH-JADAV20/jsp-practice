<%@ page import="java.util.List" %>
<%@ page import="com.user.Product" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Product List</title>
  <style>
    body {
      font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      background: #f4f7fb;
      color: #1f2937;
    }

    .container {
      max-width: 860px;
      margin: 48px auto;
      background: #fff;
      border: 1px solid #dbe3f0;
      border-radius: 10px;
      padding: 22px;
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.06);
    }

    h1 {
      margin-top: 0;
      margin-bottom: 16px;
    }

    table {
      width: 100%;
      border-collapse: collapse;
    }

    th,
    td {
      border: 1px solid #e5e7eb;
      padding: 10px;
      text-align: left;
    }

    th {
      background: #eef2f7;
    }

    .error {
      color: #b91c1c;
      background: #fee2e2;
      border: 1px solid #fecaca;
      border-radius: 8px;
      padding: 10px;
    }

    .empty {
      color: #475569;
      padding: 8px 0;
    }

    .links {
      margin-top: 14px;
      display: flex;
      gap: 14px;
      flex-wrap: wrap;
    }

    a {
      color: #0b5ed7;
      text-decoration: none;
      font-weight: 600;
    }
  </style>
</head>
<body>
  <main class="container">
    <h1>Product List</h1>

    <% if (request.getAttribute("error") != null) { %>
      <p class="error"><%= request.getAttribute("error") %></p>
    <% } else { %>
      <%
        List<Product> products = (List<Product>) request.getAttribute("products");
      %>

      <% if (products == null || products.isEmpty()) { %>
        <p class="empty">No products found.</p>
      <% } else { %>
        <table>
          <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Price</th>
            <th>Stock</th>
          </tr>
          <% for (Product product : products) { %>
            <tr>
              <td><%= product.getId() %></td>
              <td><%= product.getName() %></td>
              <td><%= String.format("%.2f", product.getPrice()) %></td>
              <td><%= product.getStock() %></td>
            </tr>
          <% } %>
        </table>
      <% } %>
    <% } %>

    <div class="links">
      <a href="index.jsp">Home</a>
      <a href="student-lookup.jsp">Student Lookup</a>
      <a href="login.jsp">Simple Login</a>
      <a href="users.jsp">User Management</a>
    </div>
  </main>
</body>
</html>
