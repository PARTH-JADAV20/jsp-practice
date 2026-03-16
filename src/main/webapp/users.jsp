<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>User Management</title>
	<style>
		:root {
			--bg: #f4f7fb;
			--card: #ffffff;
			--text: #1d2433;
			--muted: #63708a;
			--line: #e5eaf2;
			--primary: #1766d8;
			--primary-dark: #0e4fb0;
			--danger: #cc3a3a;
			--danger-dark: #a82626;
			--ok: #1f9d52;
			--warning: #b57a08;
			--shadow: 0 14px 35px rgba(23, 50, 92, 0.12);
			--radius: 14px;
		}

		* {
			box-sizing: border-box;
		}

		body {
			margin: 0;
			font-family: "Segoe UI", "Trebuchet MS", sans-serif;
			color: var(--text);
			min-height: 100vh;
			background:
				radial-gradient(circle at 15% 15%, #d9e7ff 0%, rgba(217, 231, 255, 0) 35%),
				radial-gradient(circle at 85% 85%, #d7f7e6 0%, rgba(215, 247, 230, 0) 35%),
				var(--bg);
			padding: 28px 16px;
		}

		.container {
			width: min(1100px, 96vw);
			margin: 0 auto;
		}

		.topbar {
			display: flex;
			justify-content: space-between;
			align-items: center;
			gap: 12px;
			margin-bottom: 20px;
		}

		.title {
			margin: 0;
			font-size: clamp(1.45rem, 3vw, 2rem);
			font-weight: 700;
			letter-spacing: 0.2px;
		}

		.subtitle {
			margin: 4px 0 0;
			color: var(--muted);
			font-size: 0.95rem;
		}

		.btn {
			border: 0;
			border-radius: 10px;
			padding: 10px 14px;
			font-size: 0.92rem;
			font-weight: 600;
			cursor: pointer;
			transition: transform 0.2s ease, box-shadow 0.2s ease, background 0.2s ease;
		}

		.btn:hover {
			transform: translateY(-1px);
		}

		.btn-primary {
			background: linear-gradient(120deg, var(--primary), #3f7ee0);
			color: #fff;
			box-shadow: 0 8px 20px rgba(23, 102, 216, 0.25);
		}

		.btn-primary:hover {
			background: linear-gradient(120deg, var(--primary-dark), var(--primary));
		}

		.btn-secondary {
			background: #eef2f9;
			color: #33435f;
		}

		.btn-warning {
			background: #ffe8b8;
			color: var(--warning);
		}

		.btn-danger {
			background: #ffd9d9;
			color: var(--danger);
		}

		.btn-danger:hover {
			background: #ffc7c7;
		}

		.panel {
			background: var(--card);
			border-radius: var(--radius);
			box-shadow: var(--shadow);
			overflow: hidden;
			animation: appear 360ms ease;
		}

		.table-wrap {
			width: 100%;
			overflow-x: auto;
		}

		table {
			width: 100%;
			border-collapse: collapse;
			min-width: 720px;
		}

		thead th {
			text-align: left;
			background: #133f82;
			color: #f3f7ff;
			padding: 12px;
			font-size: 0.9rem;
			letter-spacing: 0.2px;
		}

		tbody td {
			padding: 12px;
			border-bottom: 1px solid var(--line);
			color: #2b3650;
			font-size: 0.92rem;
		}

		tbody tr:hover {
			background: #f7faff;
		}

		.actions {
			display: flex;
			gap: 8px;
		}

		.badge {
			padding: 4px 8px;
			font-size: 0.8rem;
			border-radius: 999px;
			font-weight: 600;
			color: #fff;
			background: #6f7e9a;
		}

		.toast {
			position: fixed;
			top: 16px;
			right: 16px;
			z-index: 40;
			min-width: 260px;
			max-width: 92vw;
			padding: 12px 14px;
			border-radius: 10px;
			color: #fff;
			box-shadow: var(--shadow);
			transform: translateY(-12px);
			opacity: 0;
			pointer-events: none;
			transition: opacity 180ms ease, transform 180ms ease;
		}

		.toast.show {
			opacity: 1;
			transform: translateY(0);
		}

		.toast.success { background: var(--ok); }
		.toast.error { background: var(--danger); }

		.modal {
			position: fixed;
			inset: 0;
			display: none;
			align-items: center;
			justify-content: center;
			background: rgba(14, 24, 42, 0.42);
			padding: 18px;
			z-index: 30;
		}

		.modal.open {
			display: flex;
			animation: fadeIn 180ms ease;
		}

		.card {
			width: min(460px, 96vw);
			background: #fff;
			border-radius: 12px;
			box-shadow: var(--shadow);
			padding: 18px;
			animation: riseIn 230ms ease;
		}

		.card h2 {
			margin: 0 0 14px;
			font-size: 1.3rem;
		}

		.field {
			margin-bottom: 12px;
		}

		.field label {
			display: block;
			margin-bottom: 6px;
			color: #4a5874;
			font-weight: 600;
			font-size: 0.88rem;
		}

		.field input {
			width: 100%;
			border: 1px solid #d7deea;
			border-radius: 8px;
			padding: 9px 10px;
			font-size: 0.92rem;
			outline: none;
			transition: border-color 0.2s ease, box-shadow 0.2s ease;
		}

		.field input:focus {
			border-color: #4a8df2;
			box-shadow: 0 0 0 3px rgba(74, 141, 242, 0.18);
		}

		.row {
			display: flex;
			gap: 10px;
			justify-content: flex-end;
			margin-top: 8px;
		}

		.empty {
			padding: 28px;
			text-align: center;
			color: #687691;
		}

		.loading {
			padding: 18px;
			color: #4e6184;
			font-weight: 600;
		}

		@keyframes appear {
			from { opacity: 0; transform: translateY(8px); }
			to { opacity: 1; transform: translateY(0); }
		}

		@keyframes fadeIn {
			from { opacity: 0; }
			to { opacity: 1; }
		}

		@keyframes riseIn {
			from { opacity: 0; transform: translateY(10px) scale(0.98); }
			to { opacity: 1; transform: translateY(0) scale(1); }
		}

		@media (max-width: 720px) {
			.topbar {
				flex-direction: column;
				align-items: stretch;
			}

			.title-block {
				text-align: center;
			}

			.btn-primary {
				width: 100%;
			}
		}
	</style>
</head>
<body>
<div class="container">
	<div class="topbar">
		<div class="title-block">
			<h1 class="title">User Management</h1>
			<p class="subtitle">Create, edit, and manage users from one clean dashboard.</p>
		</div>
		<button class="btn btn-primary" id="addUserBtn">+ Add New User</button>
	</div>

	<div class="panel">
		<div class="table-wrap">
			<table>
				<thead>
				<tr>
					<th>#</th>
					<th>Name</th>
					<th>Email</th>
					<th>Phone</th>
					<th>Actions</th>
				</tr>
				</thead>
				<tbody id="userRows">
				<tr>
					<td class="loading" colspan="5">Loading users...</td>
				</tr>
				</tbody>
			</table>
		</div>
	</div>
</div>

<div id="toast" class="toast"></div>

<div id="userModal" class="modal" aria-hidden="true">
	<div class="card">
		<h2 id="formTitle">Add New User</h2>
		<form id="userForm">
			<input type="hidden" id="userId" name="id">
			<div class="field">
				<label for="name">Full Name</label>
				<input id="name" name="name" type="text" maxlength="100" required>
			</div>
			<div class="field">
				<label for="email">Email</label>
				<input id="email" name="email" type="email" maxlength="100" required>
			</div>
			<div class="field">
				<label for="phone">Phone</label>
				<input id="phone" name="phone" type="text" maxlength="15" pattern="[0-9]{7,15}">
			</div>
			<div class="row">
				<button type="button" class="btn btn-secondary" id="cancelBtn">Cancel</button>
				<button type="submit" class="btn btn-primary" id="saveBtn">Add User</button>
			</div>
		</form>
	</div>
</div>

<script>
	const userRows = document.getElementById("userRows");
	const addUserBtn = document.getElementById("addUserBtn");
	const userModal = document.getElementById("userModal");
	const userForm = document.getElementById("userForm");
	const formTitle = document.getElementById("formTitle");
	const saveBtn = document.getElementById("saveBtn");
	const cancelBtn = document.getElementById("cancelBtn");
	const toast = document.getElementById("toast");

	const userId = document.getElementById("userId");
	const nameInput = document.getElementById("name");
	const emailInput = document.getElementById("email");
	const phoneInput = document.getElementById("phone");

	let editing = false;

	function escapeHtml(value) {
		return (value || "")
			.replace(/&/g, "&amp;")
			.replace(/</g, "&lt;")
			.replace(/>/g, "&gt;")
			.replace(/\"/g, "&quot;")
			.replace(/'/g, "&#039;");
	}

	function showToast(message, type) {
		toast.textContent = message;
		toast.className = "toast " + (type === "error" ? "error" : "success") + " show";
		setTimeout(() => {
			toast.className = "toast " + (type === "error" ? "error" : "success");
		}, 2200);
	}

	function openModal(isEdit) {
		editing = isEdit;
		formTitle.textContent = isEdit ? "Edit User" : "Add New User";
		saveBtn.textContent = isEdit ? "Update User" : "Add User";
		userModal.classList.add("open");
		userModal.setAttribute("aria-hidden", "false");
		nameInput.focus();
	}

	function closeModal() {
		userModal.classList.remove("open");
		userModal.setAttribute("aria-hidden", "true");
		userForm.reset();
		userId.value = "";
		editing = false;
	}

	async function readJsonOrError(response) {
		const data = await response.json().catch(() => ({}));
		if (!response.ok) {
			throw new Error(data.error || "Request failed");
		}
		return data;
	}

	async function loadUsers() {
		try {
			const response = await fetch("users?action=list", {
				headers: { "Accept": "application/json" }
			});
			const users = await readJsonOrError(response);

			if (!Array.isArray(users) || users.length === 0) {
				userRows.innerHTML = '<tr><td colspan="5" class="empty">No users found. Add your first user.</td></tr>';
				return;
			}

			userRows.innerHTML = users.map((user, index) => {
				return `
					<tr>
						<td>${index + 1}</td>
						<td>${escapeHtml(user.name)}</td>
						<td>${escapeHtml(user.email)}</td>
						<td>${escapeHtml(user.phone)}</td>
						<td>
							<div class="actions">
								<button class="btn btn-warning" onclick="editUser(${user.id}, '${escapeHtml(user.name)}', '${escapeHtml(user.email)}', '${escapeHtml(user.phone)}')">Edit</button>
								<button class="btn btn-danger" onclick="deleteUser(${user.id})">Delete</button>
							</div>
						</td>
					</tr>
				`;
			}).join("");
		} catch (error) {
			userRows.innerHTML = `<tr><td colspan="5" class="empty">${escapeHtml(error.message)}</td></tr>`;
			showToast(error.message, "error");
		}
	}

	window.editUser = function (id, name, email, phone) {
		userId.value = id;
		nameInput.value = name;
		emailInput.value = email;
		phoneInput.value = phone;
		openModal(true);
	};

	window.deleteUser = async function (id) {
		const ok = window.confirm("Delete this user?");
		if (!ok) {
			return;
		}

		try {
			const params = new URLSearchParams();
			params.append("action", "delete");
			params.append("id", String(id));

			const response = await fetch("users", {
				method: "POST",
				headers: { "Content-Type": "application/x-www-form-urlencoded" },
				body: params.toString()
			});

			const result = await readJsonOrError(response);
			showToast(result.message || "User deleted", "success");
			await loadUsers();
		} catch (error) {
			showToast(error.message, "error");
		}
	};

	addUserBtn.addEventListener("click", () => openModal(false));
	cancelBtn.addEventListener("click", closeModal);

	userModal.addEventListener("click", (event) => {
		if (event.target === userModal) {
			closeModal();
		}
	});

	userForm.addEventListener("submit", async (event) => {
		event.preventDefault();

		const params = new URLSearchParams();
		params.append("action", editing ? "update" : "create");
		params.append("name", nameInput.value.trim());
		params.append("email", emailInput.value.trim());
		params.append("phone", phoneInput.value.trim());

		if (editing) {
			params.append("id", userId.value);
		}

		try {
			const response = await fetch("users", {
				method: "POST",
				headers: { "Content-Type": "application/x-www-form-urlencoded" },
				body: params.toString()
			});

			const result = await readJsonOrError(response);
			showToast(result.message || "Saved", "success");
			closeModal();
			await loadUsers();
		} catch (error) {
			showToast(error.message, "error");
		}
	});

	loadUsers();
</script>
</body>
</html>
