package com.user;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/users")
public class UserServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = valueOrDefault(request.getParameter("action"), "list");

		switch (action) {
			case "list":
				listUsers(response);
				break;
			case "get":
				getUserById(request, response);
				break;
			default:
				sendError(response, HttpServletResponse.SC_BAD_REQUEST,
						"Invalid action. Use action=list or action=get&id=...");
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = valueOrDefault(request.getParameter("action"), "create");

		switch (action) {
			case "create":
				createUser(request, response);
				break;
			case "update":
				updateUser(request, response);
				break;
			case "delete":
				deleteUser(request, response);
				break;
			default:
				sendError(response, HttpServletResponse.SC_BAD_REQUEST,
						"Invalid action. Use action=create, update, or delete");
		}
	}

	private void listUsers(HttpServletResponse response) throws IOException {
		String sql = "SELECT id, name, email, phone FROM users ORDER BY id";
		List<String> rows = new ArrayList<>();

		try (Connection conn = DBConnection.getConnection();
			 PreparedStatement ps = conn.prepareStatement(sql);
			 ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				String row = "{"
						+ "\"id\":" + rs.getInt("id") + ","
						+ "\"name\":\"" + escapeJson(rs.getString("name")) + "\","
						+ "\"email\":\"" + escapeJson(rs.getString("email")) + "\","
						+ "\"phone\":\"" + escapeJson(rs.getString("phone")) + "\""
						+ "}";
				rows.add(row);
			}

			String json = "[" + String.join(",", rows) + "]";
			sendJson(response, HttpServletResponse.SC_OK, json);
		} catch (SQLException | NullPointerException e) {
			sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
					"Failed to list users: " + e.getMessage());
		}
	}

	private void getUserById(HttpServletRequest request, HttpServletResponse response) throws IOException {
		Integer id = parseInt(request.getParameter("id"));
		if (id == null) {
			sendError(response, HttpServletResponse.SC_BAD_REQUEST, "id is required and must be a number");
			return;
		}

		String sql = "SELECT id, name, email, phone FROM users WHERE id = ?";
		try (Connection conn = DBConnection.getConnection();
			 PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (!rs.next()) {
					sendError(response, HttpServletResponse.SC_NOT_FOUND, "User not found");
					return;
				}

				String json = "{"
						+ "\"id\":" + rs.getInt("id") + ","
						+ "\"name\":\"" + escapeJson(rs.getString("name")) + "\","
						+ "\"email\":\"" + escapeJson(rs.getString("email")) + "\","
						+ "\"phone\":\"" + escapeJson(rs.getString("phone")) + "\""
						+ "}";
				sendJson(response, HttpServletResponse.SC_OK, json);
			}
		} catch (SQLException | NullPointerException e) {
			sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
					"Failed to get user: " + e.getMessage());
		}
	}

	private void createUser(HttpServletRequest request, HttpServletResponse response) throws IOException {
		String name = trimToNull(request.getParameter("name"));
		String email = trimToNull(request.getParameter("email"));
		String phone = trimToNull(request.getParameter("phone"));

		if (name == null || email == null) {
			sendError(response, HttpServletResponse.SC_BAD_REQUEST, "name and email are required");
			return;
		}

		String sql = "INSERT INTO users(name, email, phone) VALUES(?, ?, ?)";
		try (Connection conn = DBConnection.getConnection();
			 PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, name);
			ps.setString(2, email);
			ps.setString(3, phone);

			int affected = ps.executeUpdate();
			if (affected > 0) {
				sendJson(response, HttpServletResponse.SC_CREATED,
						"{\"message\":\"User created successfully\"}");
				return;
			}

			sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "User was not created");
		} catch (SQLException | NullPointerException e) {
			sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
					"Failed to create user: " + e.getMessage());
		}
	}

	private void updateUser(HttpServletRequest request, HttpServletResponse response) throws IOException {
		Integer id = parseInt(request.getParameter("id"));
		String name = trimToNull(request.getParameter("name"));
		String email = trimToNull(request.getParameter("email"));
		String phone = trimToNull(request.getParameter("phone"));

		if (id == null || name == null || email == null) {
			sendError(response, HttpServletResponse.SC_BAD_REQUEST,
					"id, name and email are required");
			return;
		}

		String sql = "UPDATE users SET name = ?, email = ?, phone = ? WHERE id = ?";
		try (Connection conn = DBConnection.getConnection();
			 PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, name);
			ps.setString(2, email);
			ps.setString(3, phone);
			ps.setInt(4, id);

			int affected = ps.executeUpdate();
			if (affected == 0) {
				sendError(response, HttpServletResponse.SC_NOT_FOUND, "User not found");
				return;
			}

			sendJson(response, HttpServletResponse.SC_OK,
					"{\"message\":\"User updated successfully\"}");
		} catch (SQLException | NullPointerException e) {
			sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
					"Failed to update user: " + e.getMessage());
		}
	}

	private void deleteUser(HttpServletRequest request, HttpServletResponse response) throws IOException {
		Integer id = parseInt(request.getParameter("id"));
		if (id == null) {
			sendError(response, HttpServletResponse.SC_BAD_REQUEST, "id is required and must be a number");
			return;
		}

		String sql = "DELETE FROM users WHERE id = ?";
		try (Connection conn = DBConnection.getConnection();
			 PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setInt(1, id);
			int affected = ps.executeUpdate();

			if (affected == 0) {
				sendError(response, HttpServletResponse.SC_NOT_FOUND, "User not found");
				return;
			}

			sendJson(response, HttpServletResponse.SC_OK,
					"{\"message\":\"User deleted successfully\"}");
		} catch (SQLException | NullPointerException e) {
			sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
					"Failed to delete user: " + e.getMessage());
		}
	}

	private void sendJson(HttpServletResponse response, int status, String body) throws IOException {
		response.setStatus(status);
		response.setContentType("application/json");
		response.setCharacterEncoding("UTF-8");

		try (PrintWriter out = response.getWriter()) {
			out.write(body);
		}
	}

	private void sendError(HttpServletResponse response, int status, String message) throws IOException {
		String json = "{\"error\":\"" + escapeJson(message) + "\"}";
		sendJson(response, status, json);
	}

	private Integer parseInt(String value) {
		try {
			return Integer.parseInt(value);
		} catch (NumberFormatException e) {
			return null;
		}
	}

	private String trimToNull(String value) {
		if (value == null) {
			return null;
		}
		String trimmed = value.trim();
		return trimmed.isEmpty() ? null : trimmed;
	}

	private String valueOrDefault(String value, String fallback) {
		String normalized = trimToNull(value);
		return normalized == null ? fallback : normalized;
	}

	private String escapeJson(String value) {
		if (value == null) {
			return "";
		}
		return value.replace("\\", "\\\\").replace("\"", "\\\"");
	}
}
