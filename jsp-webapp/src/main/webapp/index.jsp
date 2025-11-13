<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.webapp.dao.*, java.util.*" %>
<%
    UserDAO userDAO = new UserDAO();
    ProductDAO productDAO = new ProductDAO();
    CategoryDAO categoryDAO = new CategoryDAO();
    OrderDAO orderDAO = new OrderDAO();

    int userCount = userDAO.getAllUsers().size();
    int productCount = productDAO.getAllProducts().size();
    int categoryCount = categoryDAO.getAllCategories().size();
    int orderCount = orderDAO.getAllOrders().size();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - JSP CRUD Application</title>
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
            <h1>Welcome to CRUD Manager</h1>
            <p style="color: var(--text-light); font-size: 1.125rem; margin-bottom: 2rem;">
                A beautiful and modern web application for managing your data with full CRUD operations.
            </p>

            <div class="dashboard">
                <div class="stat-card" style="background: linear-gradient(135deg, #667eea, #764ba2);">
                    <h3>Total Users</h3>
                    <div class="number"><%= userCount %></div>
                    <a href="${pageContext.request.contextPath}/users/list" class="btn btn-sm" style="background: rgba(255,255,255,0.2); margin-top: 1rem;">View All</a>
                </div>

                <div class="stat-card" style="background: linear-gradient(135deg, #f093fb, #f5576c);">
                    <h3>Total Products</h3>
                    <div class="number"><%= productCount %></div>
                    <a href="${pageContext.request.contextPath}/products/list" class="btn btn-sm" style="background: rgba(255,255,255,0.2); margin-top: 1rem;">View All</a>
                </div>

                <div class="stat-card" style="background: linear-gradient(135deg, #4facfe, #00f2fe);">
                    <h3>Categories</h3>
                    <div class="number"><%= categoryCount %></div>
                    <a href="${pageContext.request.contextPath}/categories/list" class="btn btn-sm" style="background: rgba(255,255,255,0.2); margin-top: 1rem;">View All</a>
                </div>

                <div class="stat-card" style="background: linear-gradient(135deg, #43e97b, #38f9d7);">
                    <h3>Total Orders</h3>
                    <div class="number"><%= orderCount %></div>
                    <a href="${pageContext.request.contextPath}/orders/list" class="btn btn-sm" style="background: rgba(255,255,255,0.2); margin-top: 1rem;">View All</a>
                </div>
            </div>

            <div class="card-grid" style="margin-top: 3rem;">
                <div class="card">
                    <h3>User Management</h3>
                    <p style="color: var(--text-light); margin-bottom: 1rem;">Create, read, update, and delete user accounts with complete profile management.</p>
                    <div class="btn-group">
                        <a href="${pageContext.request.contextPath}/users/list" class="btn btn-primary btn-sm">Manage Users</a>
                        <a href="${pageContext.request.contextPath}/users/add" class="btn btn-success btn-sm">Add New User</a>
                    </div>
                </div>

                <div class="card">
                    <h3>Product Catalog</h3>
                    <p style="color: var(--text-light); margin-bottom: 1rem;">Manage your product inventory with prices, descriptions, and stock levels.</p>
                    <div class="btn-group">
                        <a href="${pageContext.request.contextPath}/products/list" class="btn btn-primary btn-sm">Manage Products</a>
                        <a href="${pageContext.request.contextPath}/products/add" class="btn btn-success btn-sm">Add New Product</a>
                    </div>
                </div>

                <div class="card">
                    <h3>Category System</h3>
                    <p style="color: var(--text-light); margin-bottom: 1rem;">Organize products efficiently with a comprehensive category management system.</p>
                    <div class="btn-group">
                        <a href="${pageContext.request.contextPath}/categories/list" class="btn btn-primary btn-sm">Manage Categories</a>
                        <a href="${pageContext.request.contextPath}/categories/add" class="btn btn-success btn-sm">Add New Category</a>
                    </div>
                </div>

                <div class="card">
                    <h3>Order Processing</h3>
                    <p style="color: var(--text-light); margin-bottom: 1rem;">Track and manage customer orders with status updates and detailed information.</p>
                    <div class="btn-group">
                        <a href="${pageContext.request.contextPath}/orders/list" class="btn btn-primary btn-sm">Manage Orders</a>
                        <a href="${pageContext.request.contextPath}/orders/add" class="btn btn-success btn-sm">Create New Order</a>
                    </div>
                </div>
            </div>

            <div class="alert alert-info" style="margin-top: 3rem;">
                <strong>8 Complete CRUD Operations Available!</strong> This application implements full Create, Read, Update, and Delete functionality for Users and Products (2x4=8 operations), plus additional CRUD operations for Categories and Orders.
            </div>
        </div>
    </div>

    <footer>
        <p>&copy; 2025 JSP CRUD Manager. Built with Jakarta Server Pages, JDBC, and H2 Database.</p>
    </footer>
</body>
</html>
