# JSP Unit 3 Learning Project

This project is a hands-on **JSP + Servlet + JDBC** learning workspace for Java web development.

It demonstrates three practical problems:

1. **Student Lookup** (Form -> Servlet -> DB -> JSP)
2. **Product List Display** (Servlet `doGet()` -> `ResultSet` -> JSP table loop)
3. **Simple Login with Session** (credential check -> `HttpSession` -> protected JSP)

## Tech Stack

- Java 17
- JSP / Servlet API 4.0
- JDBC (MySQL)
- Apache Tomcat (WAR deployment)
- Maven (`war` packaging)

## Project Structure

### Java classes

- `src/main/java/com/user/DBConnection.java`
- `src/main/java/com/user/SearchServlet.java`
- `src/main/java/com/user/ProductListServlet.java`
- `src/main/java/com/user/Product.java`
- `src/main/java/com/user/LoginServlet.java`
- `src/main/java/com/user/LogoutServlet.java`
- `src/main/java/com/user/UserServlet.java` (separate user-management API flow)

### JSP pages

- `src/main/webapp/index.jsp` (task hub)
- `src/main/webapp/student-lookup.jsp`
- `src/main/webapp/result.jsp`
- `src/main/webapp/products.jsp`
- `src/main/webapp/login.jsp`
- `src/main/webapp/welcome.jsp`
- `src/main/webapp/users.jsp`

### Config and SQL

- `src/main/webapp/WEB-INF/web.xml`
- `schema.sql`
- `pom.xml`

## Core Concepts You Practiced

## 1) JDBC Connection Handling

`DBConnection.java` centralizes database access:

- loads MySQL driver: `Class.forName("com.mysql.cj.jdbc.Driver")`
- creates connection using `DriverManager.getConnection(...)`
- returns `Connection` to servlets

Why this matters:

- separates DB logic from page rendering
- reusable for multiple servlets

## 2) PreparedStatement (SQL Injection Safety)

Used in all servlet DB queries, for example:

```java
String sql = "SELECT id, name, marks FROM students WHERE id = ?";
PreparedStatement statement = connection.prepareStatement(sql);
statement.setInt(1, studentId);
```

Why this matters:

- avoids string-concatenated SQL
- protects against SQL injection
- supports typed parameters (`setInt`, `setString`, etc.)

## 3) RequestDispatcher + Forward

Forwarding pattern used when rendering JSP in the **same request**:

```java
RequestDispatcher dispatcher = request.getRequestDispatcher("/result.jsp");
dispatcher.forward(request, response);
```

Why this matters:

- request attributes remain available in JSP
- no extra client round trip

## 4) Redirect vs Forward

You used both patterns correctly:

- **Forward**: on validation/database errors, show message on same flow (`login.jsp`, `result.jsp`)
- **Redirect**: after successful login (`/login` -> `/welcome.jsp`) to avoid form resubmission and create a clean navigation state

## 5) JSP Scriptlets and Expressions

Examples used:

- scriptlet blocks: `<% ... %>`
- expression output: `<%= ... %>`

Where:

- `result.jsp` prints lookup output and error
- `products.jsp` loops list with scriptlet `for` loop
- `welcome.jsp` reads session and guards protected content

Note:

- scriptlets are useful for learning internals, but production apps usually prefer JSTL/EL + MVC service layers.

## 6) HttpSession Authentication State

Login flow stores current user in session:

```java
HttpSession session = request.getSession(true);
session.setAttribute("loggedInUser", username);
```

Protected page (`welcome.jsp`) checks session and redirects to login if missing.

Logout flow invalidates session:

```java
session.invalidate();
```

## 7) Servlet Mapping with Annotations

Servlet mappings are declared with `@WebServlet`:

- `@WebServlet("/search-student")`
- `@WebServlet("/products")`
- `@WebServlet("/login")`
- `@WebServlet("/logout")`

No XML servlet mapping needed due to annotation-based configuration.

## Problem-by-Problem Breakdown

## Problem 1: Student Lookup

### Files

- `student-lookup.jsp`
- `SearchServlet.java`
- `result.jsp`

### Flow

`student-lookup.jsp` -> `POST /search-student` -> JDBC query -> `forward` -> `result.jsp`

### What it demonstrates

- Form handling (`request.getParameter("studentId")`)
- Input parsing and validation
- `PreparedStatement` query
- Request attributes to JSP
- JSP expressions for display

## Problem 2: Product List Display

### Files

- `Product.java`
- `ProductListServlet.java`
- `products.jsp`

### Flow

`GET /products` -> fetch all rows using `ResultSet` -> create `List<Product>` -> `forward` to JSP -> render HTML table

### What it demonstrates

- `doGet()` list page loading
- Iterating `ResultSet`
- Passing collection to JSP
- JSP scriptlet loop for table rendering

## Problem 3: Simple Login with Session

### Files

- `login.jsp`
- `LoginServlet.java`
- `welcome.jsp`
- `LogoutServlet.java`

### Flow

`login.jsp` -> `POST /login` -> JDBC credential check ->

- success: session created + `redirect` to `welcome.jsp`
- failure: `forward` back to `login.jsp` with error

`welcome.jsp` checks session; `logout` invalidates session.

### What it demonstrates

- Login form handling
- DB credential verification
- `HttpSession` lifecycle
- difference between redirect and forward
- simple protected page guard logic

## Database Setup

Run `schema.sql` in MySQL (`userdb` database).

It includes tables and sample data for:

- `users` (existing user-management flow)
- `students` (Problem 1)
- `products` (Problem 2)
- `login_users` (Problem 3)

Important:

- `login_users` is intentionally separate from `users` to avoid conflicting schemas with the existing `UserServlet` task.

## Build and Run

## 1) Configure DB credentials

Update as needed in `DBConnection.java`:

- URL: `jdbc:mysql://localhost:3306/userdb`
- username
- password

## 2) Build WAR

```powershell
mvn clean package -DskipTests
```

## 3) Deploy to Tomcat

Copy:

- `target/jsp-unit3-1.0-SNAPSHOT.war`

to:

- `<TOMCAT_HOME>/webapps/`

Start Tomcat and open:

- `http://localhost:8080/jsp-unit3-1.0-SNAPSHOT/`

## App URLs

- Task hub: `/jsp-unit3-1.0-SNAPSHOT/`
- Problem 1: `/jsp-unit3-1.0-SNAPSHOT/student-lookup.jsp`
- Problem 2: `/jsp-unit3-1.0-SNAPSHOT/products`
- Problem 3: `/jsp-unit3-1.0-SNAPSHOT/login.jsp`
- User management page: `/jsp-unit3-1.0-SNAPSHOT/users.jsp`

## Sample Login Credentials

Inserted by `schema.sql`:

- `admin / admin123`
- `student / student123`

## Common Issues and Fixes

## Table not found

Error example: `Table 'userdb.students' doesn't exist`

Fix:

- Ensure `schema.sql` was executed against `userdb`.
- Recheck DB URL in `DBConnection.java`.

## MySQL command not recognized in terminal

Fix options:

- use MySQL Workbench to run SQL
- or add MySQL `bin` folder to PATH and restart terminal

## Login always fails

Checklist:

- verify rows exist in `login_users`
- ensure username/password match exactly
- confirm DB credentials are correct

## Learning Notes (What to Improve Next)

1. Move plain passwords to hashed storage (BCrypt).
2. Replace JSP scriptlets with JSTL/EL for cleaner separation.
3. Externalize DB config to environment variables or properties.
4. Add DAO/service layer for stronger MVC structure.
5. Add input validation utilities and server-side sanitization.

## Final Summary

You now have a multi-task Java web learning project that covers:

- servlet lifecycle (`doGet`, `doPost`)
- JDBC queries and updates with `PreparedStatement`
- request attribute passing and JSP rendering
- scriptlet-based dynamic table rendering
- session-based login/logout and protected page behavior
- practical navigation across multiple independent JSP/Servlet tasks
