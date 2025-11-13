<%@ page import="com.webapp.model.Order" %>
<% Order order = (Order) request.getAttribute("order"); %>
<!DOCTYPE html>
<html>
<head><title>Order Details</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
    <nav><div class="container"><div class="logo">CRUD Manager</div>
    <ul class="nav-links"><li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
    <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
    <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
    <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li></ul></div></nav>

    <div class="container"><div class="content"><h1>Order #<%= order.getId() %></h1>
    <div class="card">
        <p><strong>Customer:</strong> <%= order.getUserName() != null ? order.getUserName() : "User #" + order.getUserId() %></p>
        <p><strong>Total Amount:</strong> $<%= order.getTotalAmount() %></p>
        <p><strong>Status:</strong> <span class="badge <%= order.getStatus().equals("Completed") ? "badge-success" : "badge-warning" %>"><%= order.getStatus() %></span></p>
        <p><strong>Shipping Address:</strong> <%= order.getShippingAddress() != null ? order.getShippingAddress() : "-" %></p>
        <p><strong>Created:</strong> <%= order.getCreatedAt() %></p>
    </div>
    <div class="btn-group" style="margin-top:2rem;">
        <a href="${pageContext.request.contextPath}/orders/edit?id=<%= order.getId() %>" class="btn btn-warning">Edit</a>
        <a href="${pageContext.request.contextPath}/orders/list" class="btn btn-primary">Back</a>
    </div></div></div>
</body>
</html>
