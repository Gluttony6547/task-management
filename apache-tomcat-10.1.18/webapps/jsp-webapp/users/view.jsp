<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.webapp.model.User" %>
<% User user = (User) request.getAttribute("user"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View User</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav>
        <div class="container">
            <div class="logo">CRUD Manager</div>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
                <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
                <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
                <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
                <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="content">
            <h1>User Details</h1>
            <div class="card">
                <p><strong>ID:</strong> <%= user.getId() %></p>
                <p><strong>Username:</strong> <%= user.getUsername() %></p>
                <p><strong>Email:</strong> <%= user.getEmail() %></p>
                <p><strong>Full Name:</strong> <%= user.getFullName() != null ? user.getFullName() : "-" %></p>
                <p><strong>Phone:</strong> <%= user.getPhone() != null ? user.getPhone() : "-" %></p>
                <p><strong>Address:</strong> <%= user.getAddress() != null ? user.getAddress() : "-" %></p>
                <p><strong>Created At:</strong> <%= user.getCreatedAt() %></p>
            </div>
            <div class="btn-group" style="margin-top: 2rem;">
                <a href="${pageContext.request.contextPath}/users/edit?id=<%= user.getId() %>" class="btn btn-warning">Edit</a>
                <a href="${pageContext.request.contextPath}/users/list" class="btn btn-primary">Back to List</a>
            </div>
        </div>
    </div>
</body>
</html>
