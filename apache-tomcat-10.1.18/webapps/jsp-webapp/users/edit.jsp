<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.webapp.model.User" %>
<% User user = (User) request.getAttribute("user"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit User</title>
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
            <h1>Edit User</h1>
            <form method="post" action="${pageContext.request.contextPath}/users/update">
                <input type="hidden" name="id" value="<%= user.getId() %>">
                <div class="form-group">
                    <label for="username">Username *</label>
                    <input type="text" id="username" name="username" class="form-control" value="<%= user.getUsername() %>" required>
                </div>
                <div class="form-group">
                    <label for="email">Email *</label>
                    <input type="email" id="email" name="email" class="form-control" value="<%= user.getEmail() %>" required>
                </div>
                <div class="form-group">
                    <label for="password">Password *</label>
                    <input type="password" id="password" name="password" class="form-control" value="<%= user.getPassword() %>" required>
                </div>
                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <input type="text" id="fullName" name="fullName" class="form-control" value="<%= user.getFullName() != null ? user.getFullName() : "" %>">
                </div>
                <div class="form-group">
                    <label for="phone">Phone</label>
                    <input type="tel" id="phone" name="phone" class="form-control" value="<%= user.getPhone() != null ? user.getPhone() : "" %>">
                </div>
                <div class="form-group">
                    <label for="address">Address</label>
                    <textarea id="address" name="address" class="form-control"><%= user.getAddress() != null ? user.getAddress() : "" %></textarea>
                </div>
                <div class="btn-group">
                    <button type="submit" class="btn btn-success">Update User</button>
                    <a href="${pageContext.request.contextPath}/users/list" class="btn btn-danger">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
