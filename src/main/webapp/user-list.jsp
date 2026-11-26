<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Management Application</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
	integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T"
	crossorigin="anonymous">
<style>
	body {
		background-color: #f4f6f9;
		color: #333;
		font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	}
	.navbar-custom {
		background: linear-gradient(90deg, #1e3c72 0%, #2a5298 100%);
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
	}
	.navbar-brand {
		font-weight: 600;
		letter-spacing: 0.3px;
	}
	.main-container {
		max-width: 1050px;
		margin: 32px auto;
		padding: 0 15px;
	}
	.card-custom {
		background: #ffffff;
		border: none;
		border-radius: 10px;
		box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06);
		padding: 28px;
	}
	.page-header-bar {
		display: flex;
		flex-wrap: wrap;
		justify-content: space-between;
		align-items: center;
		gap: 12px;
		margin-bottom: 20px;
		padding-bottom: 14px;
		border-bottom: 1px solid #e9ecef;
	}
	.page-title {
		margin: 0;
		font-size: 1.5rem;
		font-weight: 600;
		color: #1e3c72;
	}
	.table thead th {
		background-color: #f8f9fa;
		color: #495057;
		font-weight: 600;
		border-top: none;
		border-bottom: 2px solid #dee2e6;
	}
	.table tbody tr {
		vertical-align: middle;
		transition: background-color 0.15s ease;
	}
	.table tbody tr:hover {
		background-color: #f1f5ff;
	}
	.btn-action {
		padding: 4px 10px;
		font-size: 0.85rem;
		border-radius: 5px;
	}
	.empty-state {
		text-align: center;
		padding: 36px 15px;
		color: #6c757d;
	}
</style>
</head>
<body>

	<header>
		<nav class="navbar navbar-expand-md navbar-dark navbar-custom">
			<div class="container">
				<a href="<%=request.getContextPath()%>/list" class="navbar-brand">
					User Management Application
				</a>

				<button class="navbar-toggler" type="button" data-toggle="collapse"
					data-target="#navbarNav" aria-controls="navbarNav"
					aria-expanded="false" aria-label="Toggle navigation">
					<span class="navbar-toggler-icon"></span>
				</button>

				<div class="collapse navbar-collapse" id="navbarNav">
					<ul class="navbar-nav ml-auto">
						<li class="nav-item active">
							<a href="<%=request.getContextPath()%>/list" class="nav-link">Users</a>
						</li>
						<li class="nav-item">
							<a href="<%=request.getContextPath()%>/new" class="nav-link">Add User</a>
						</li>
					</ul>
				</div>
			</div>
		</nav>
	</header>

	<main class="main-container">
		<div class="card-custom">
			<div class="page-header-bar">
				<h3 class="page-title">List of Users</h3>
				<a href="<%=request.getContextPath()%>/new" class="btn btn-success btn-sm px-3 py-2 font-weight-bold">
					+ Add New User
				</a>
			</div>

			<div class="table-responsive">
				<table class="table table-hover table-bordered mb-0">
					<thead>
						<tr>
							<th style="width: 8%;">ID</th>
							<th style="width: 24%;">Name</th>
							<th style="width: 28%;">Email</th>
							<th style="width: 20%;">Country</th>
							<th style="width: 20%;" class="text-center">Actions</th>
						</tr>
					</thead>
					<tbody>
						<c:choose>
							<c:when test="${not empty listUser}">
								<c:forEach var="user" items="${listUser}">
									<tr>
										<td><c:out value="${user.id}" /></td>
										<td><strong><c:out value="${user.name}" /></strong></td>
										<td><c:out value="${user.email}" /></td>
										<td><c:out value="${user.country}" /></td>
										<td class="text-center">
											<a href="edit?id=<c:out value='${user.id}' />"
												class="btn btn-outline-primary btn-action mr-1">Edit</a>
											<a href="delete?id=<c:out value='${user.id}' />"
												class="btn btn-outline-danger btn-action"
												onclick="return confirm('Are you sure you want to delete this user?');">Delete</a>
										</td>
									</tr>
								</c:forEach>
							</c:when>
							<c:otherwise>
								<tr>
									<td colspan="5" class="empty-state">
										No users found. Click <strong>"+ Add New User"</strong> to create one.
									</td>
								</tr>
							</c:otherwise>
						</c:choose>
					</tbody>
				</table>
			</div>
		</div>
	</main>

	<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"
		integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo"
		crossorigin="anonymous"></script>
	<script
		src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"
		integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1"
		crossorigin="anonymous"></script>
	<script
		src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"
		integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM"
		crossorigin="anonymous"></script>
</body>
</html>