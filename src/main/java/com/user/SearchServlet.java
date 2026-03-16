package com.user;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/search-student")
public class SearchServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String studentIdParam = request.getParameter("studentId");

        Integer studentId;
        try {
            studentId = Integer.valueOf(studentIdParam);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid student ID. Please enter a number.");
            forwardToResult(request, response);
            return;
        }

        String sql = "SELECT id, name, marks FROM students WHERE id = ?";

        try (Connection connection = DBConnection.getConnection()) {
            if (connection == null) {
                request.setAttribute("error", "Database connection failed.");
                forwardToResult(request, response);
                return;
            }

            ensureStudentsTableExists(connection);

            try (PreparedStatement statement = connection.prepareStatement(sql)) {
                statement.setInt(1, studentId);

                try (ResultSet resultSet = statement.executeQuery()) {
                    if (resultSet.next()) {
                        request.setAttribute("studentId", resultSet.getInt("id"));
                        request.setAttribute("studentName", resultSet.getString("name"));
                        request.setAttribute("studentMarks", resultSet.getInt("marks"));
                    } else {
                        request.setAttribute("error", "No student found with ID " + studentId + ".");
                    }
                }
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Error while fetching student details: " + e.getMessage());
        }

        forwardToResult(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/student-lookup.jsp");
    }

    private void forwardToResult(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/result.jsp");
        dispatcher.forward(request, response);
    }

    private void ensureStudentsTableExists(Connection connection) throws SQLException {
        String createTableSql = "CREATE TABLE IF NOT EXISTS students ("
                + "id INT PRIMARY KEY, "
                + "name VARCHAR(100), "
                + "marks INT"
                + ")";

        try (PreparedStatement statement = connection.prepareStatement(createTableSql)) {
            statement.executeUpdate();
        }
    }
}
