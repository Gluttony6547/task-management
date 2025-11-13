<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.webapp.model.Product, java.util.List" %>
<%
    @SuppressWarnings("unchecked")
    List<Product> products = (List<Product>) request.getAttribute("products");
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
    <title>Product Management</title>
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
            <h1>Product Management</h1>

            <% if (successMessage != null) { %>
                <div class="alert alert-success"><%= successMessage %></div>
            <% } %>
            <% if (errorMessage != null) { %>
                <div class="alert alert-danger"><%= errorMessage %></div>
            <% } %>

            <div class="search-bar">
                <form method="get" action="${pageContext.request.contextPath}/products/list" style="display: flex; gap: 1rem; flex: 1;">
                    <input type="text" name="search" class="form-control" placeholder="Search products..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                    <button type="submit" class="btn btn-info">Search</button>
                </form>
                <a href="${pageContext.request.contextPath}/products/add" class="btn btn-success">Add New Product</a>
            </div>

            <% if (products != null && !products.isEmpty()) { %>
                <div class="card-grid">
                    <% for (Product product : products) { %>
                        <div class="card">
                            <img src="<%= product.getImageUrl() != null ? product.getImageUrl() : "https://via.placeholder.com/300x200?text=No+Image" %>" alt="<%= product.getName() %>" class="product-img">
                            <h3><%= product.getName() %></h3>
                            <p style="color: var(--text-light); min-height: 60px;"><%= product.getDescription() != null ? (product.getDescription().length() > 100 ? product.getDescription().substring(0, 100) + "..." : product.getDescription()) : "" %></p>
                            <div style="margin: 1rem 0;">
                                <span class="badge badge-info"><%= product.getCategory() %></span>
                                <span class="badge badge-success">Stock: <%= product.getStockQuantity() %></span>
                            </div>
                            <p style="font-size: 1.5rem; font-weight: 700; color: var(--primary-color); margin: 1rem 0;">$<%= product.getPrice() %></p>
                            <div class="btn-group">
                                <a href="${pageContext.request.contextPath}/products/view?id=<%= product.getId() %>" class="btn btn-info btn-sm">View</a>
                                <a href="${pageContext.request.contextPath}/products/edit?id=<%= product.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                                <form method="post" action="${pageContext.request.contextPath}/products/delete" style="display: inline;" onsubmit="return confirm('Delete this product?');">
                                    <input type="hidden" name="id" value="<%= product.getId() %>">
                                    <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                                </form>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } else { %>
                <div class="empty-state">
                    <h3>No products found</h3>
                    <p>Start by adding your first product!</p>
                    <a href="${pageContext.request.contextPath}/products/add" class="btn btn-success" style="margin-top: 1rem;">Add Product</a>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>
