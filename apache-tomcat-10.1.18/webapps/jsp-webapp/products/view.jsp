<%@ page import="com.webapp.model.Product" %>
<% Product product = (Product) request.getAttribute("product"); %>
<!DOCTYPE html>
<html>
<head><title>View Product</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
    <nav><div class="container"><div class="logo">CRUD Manager</div>
    <ul class="nav-links"><li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
    <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
    <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
    <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li></ul></div></nav>

    <div class="container"><div class="content"><h1>Product Details</h1>
    <div class="card">
        <img src="<%= product.getImageUrl() != null ? product.getImageUrl() : "https://via.placeholder.com/400x300" %>" alt="<%= product.getName() %>" style="width:100%; max-width:400px; border-radius:12px;">
        <h2 style="margin-top:1rem;"><%= product.getName() %></h2>
        <p style="font-size:2rem; color:var(--primary-color); font-weight:700;">$<%= product.getPrice() %></p>
        <p><strong>Category:</strong> <%= product.getCategory() %></p>
        <p><strong>Stock:</strong> <%= product.getStockQuantity() %> units</p>
        <p><strong>Description:</strong> <%= product.getDescription() != null ? product.getDescription() : "-" %></p>
        <p><strong>Created:</strong> <%= product.getCreatedAt() %></p>
    </div>
    <div class="btn-group" style="margin-top:2rem;">
        <a href="${pageContext.request.contextPath}/products/edit?id=<%= product.getId() %>" class="btn btn-warning">Edit</a>
        <a href="${pageContext.request.contextPath}/products/list" class="btn btn-primary">Back</a>
    </div></div></div>
</body>
</html>
