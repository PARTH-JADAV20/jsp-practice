<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>JSP Unit 3 Tasks</title>
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            padding: 24px;
            background: #f6f9ff;
        }
        .links {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            margin-top: 12px;
        }
        .link {
            display: inline-block;
            text-decoration: none;
            color: #fff;
            background: #1766d8;
            padding: 10px 14px;
            border-radius: 8px;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <h1>JSP Unit 3 Task Hub</h1>
    <p>Server Time: <%= new java.util.Date() %></p>
    <div class="links">
        <a class="link" href="student-lookup.jsp">Problem 1: Student Lookup</a>
        <a class="link" href="products">Problem 2: Product List</a>
        <a class="link" href="login.jsp">Problem 3: Simple Login</a>
        <a class="link" href="users.jsp">User Management</a>
    </div>
</body>
</html>