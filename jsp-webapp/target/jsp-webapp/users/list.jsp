<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.webapp.model.User, java.util.List" %>
<%
    @SuppressWarnings("unchecked")
    List<User> users = (List<User>) request.getAttribute("users");
    String successMessage = (String) session.getAttribute("successMessage");
    String errorMessage = (String) session.getAttribute("errorMessage");
    session.removeAttribute("successMessage");
    session.removeAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Management</title>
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
            <h1>User Management</h1>

            <% if (successMessage != null) { %>
                <div class="alert alert-success"><%= successMessage %></div>
            <% } %>

            <% if (errorMessage != null) { %>
                <div class="alert alert-danger"><%= errorMessage %></div>
            <% } %>

            <div class="search-bar">
                <form method="get" action="${pageContext.request.contextPath}/users/list" style="display: flex; gap: 1rem; flex: 1;">
                    <input type="text" name="search" class="form-control" placeholder="Search users by name, email, or username..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                    <button type="submit" class="btn btn-info">Search</button>
                </form>
                <a href="${pageContext.request.contextPath}/users/add" class="btn btn-success">Add New User</a>
            </div>

            <% if (users != null && !users.isEmpty()) { %>
                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Username</th>
                                <th>Email</th>
                                <th>Full Name</th>
                                <th>Phone</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (User user : users) { %>
                                <tr>
                                    <td><%= user.getId() %></td>
                                    <td><%= user.getUsername() %></td>
                                    <td><%= user.getEmail() %></td>
                                    <td><%= user.getFullName() != null ? user.getFullName() : "-" %></td>
                                    <td><%= user.getPhone() != null ? user.getPhone() : "-" %></td>
                                    <td>
                                        <div class="btn-group">
                                            <a href="${pageContext.request.contextPath}/users/view?id=<%= user.getId() %>" class="btn btn-info btn-sm">View</a>
                                            <a href="${pageContext.request.contextPath}/users/edit?id=<%= user.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                                            <form method="post" action="${pageContext.request.contextPath}/users/delete" style="display: inline;" onsubmit="return confirm('Are you sure you want to delete this user?');">
                                                <input type="hidden" name="id" value="<%= user.getId() %>">
                                                <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } else { %>
                <div class="empty-state">
                    <h3>No users found</h3>
                    <p>Start by adding your first user!</p>
                    <a href="${pageContext.request.contextPath}/users/add" class="btn btn-success" style="margin-top: 1rem;">Add User</a>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>
