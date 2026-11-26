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
	.form-wrapper {
		max-width: 620px;
		margin: 36px auto;
		padding: 0 15px;
	}
	.card-custom {
		background: #ffffff;
		border: none;
		border-radius: 10px;
		box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06);
		padding: 32px;
	}
	.form-header {
		margin-bottom: 24px;
		padding-bottom: 12px;
		border-bottom: 1px solid #e9ecef;
	}
	.form-title {
		margin: 0;
		font-size: 1.45rem;
		font-weight: 600;
		color: #1e3c72;
	}
	.form-group label {
		font-weight: 600;
		color: #495057;
		font-size: 0.92rem;
	}
	.form-control {
		border-radius: 6px;
		padding: 10px 12px;
	}
	.form-control:focus {
		border-color: #2a5298;
		box-shadow: 0 0 0 0.2rem rgba(42, 82, 152, 0.18);
	}
	.form-actions {
		display: flex;
		justify-content: flex-end;
		gap: 10px;
		margin-top: 24px;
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
						<li class="nav-item">
							<a href="<%=request.getContextPath()%>/list" class="nav-link">Users</a>
						</li>
						<li class="nav-item active">
							<a href="<%=request.getContextPath()%>/new" class="nav-link">Add User</a>
						</li>
					</ul>
				</div>
			</div>
		</nav>
	</header>

	<main class="form-wrapper">
		<div class="card-custom">
			<c:if test="${user != null}">
				<form action="update" method="post">
			</c:if>
			<c:if test="${user == null}">
				<form action="insert" method="post">
			</c:if>

				<div class="form-header">
					<h3 class="form-title">
						<c:if test="${user != null}">Edit User</c:if>
						<c:if test="${user == null}">Add New User</c:if>
					</h3>
				</div>

				<c:if test="${user != null}">
					<input type="hidden" name="id" value="<c:out value='${user.id}' />" />
				</c:if>

				<div class="form-group">
					<label for="name">Name</label>
					<input type="text" id="name" name="name" class="form-control"
						value="<c:out value='${user.name}' />"
						placeholder="Enter full name" required="required" />
				</div>

				<div class="form-group">
					<label for="email">Email</label>
					<input type="email" id="email" name="email" class="form-control"
						value="<c:out value='${user.email}' />"
						placeholder="Enter email address" required="required" />
				</div>

				<div class="form-group">
					<label for="country">Country</label>
					<input type="text" id="country" name="country" class="form-control"
						value="<c:out value='${user.country}' />"
						placeholder="Enter country" required="required" />
				</div>

				<div class="form-actions">
					<a href="<%=request.getContextPath()%>/list" class="btn btn-secondary">
						Cancel
					</a>
					<button type="submit" class="btn btn-success px-4">
						Save
					</button>
				</div>

			</form>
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