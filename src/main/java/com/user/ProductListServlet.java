package com.user;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/products")
public class ProductListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Product> products = new ArrayList<>();

        String sql = "SELECT id, name, price, stock FROM products ORDER BY id";

        try (Connection connection = DBConnection.getConnection()) {
            if (connection == null) {
                request.setAttribute("error", "Database connection failed.");
                forwardToProductsPage(request, response);
                return;
            }

            ensureProductsTableExists(connection);

            try (PreparedStatement statement = connection.prepareStatement(sql);
                 ResultSet resultSet = statement.executeQuery()) {

                while (resultSet.next()) {
                    Product product = new Product(
                            resultSet.getInt("id"),
                            resultSet.getString("name"),
                            resultSet.getDouble("price"),
                            resultSet.getInt("stock"));
                    products.add(product);
                }
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Error while fetching products: " + e.getMessage());
            forwardToProductsPage(request, response);
            return;
        }

        request.setAttribute("products", products);
        forwardToProductsPage(request, response);
    }

    private void ensureProductsTableExists(Connection connection) throws SQLException {
        String createTableSql = "CREATE TABLE IF NOT EXISTS products ("
                + "id INT PRIMARY KEY AUTO_INCREMENT, "
                + "name VARCHAR(100), "
                + "price DOUBLE, "
                + "stock INT"
                + ")";

        try (PreparedStatement statement = connection.prepareStatement(createTableSql)) {
            statement.executeUpdate();
        }
    }

    private void forwardToProductsPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/products.jsp");
        dispatcher.forward(request, response);
    }
}
