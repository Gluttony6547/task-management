<%@ page import="com.webapp.model.User, java.util.List" %>
<% @SuppressWarnings("unchecked") List<User> users = (List<User>) request.getAttribute("users"); %>
<!DOCTYPE html>
<html>
<head><title>Create Order</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
    <nav><div class="container"><div class="logo">CRUD Manager</div>
    <ul class="nav-links"><li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
    <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
    <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
    <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li></ul></div></nav>

    <div class="container"><div class="content"><h1>Create Order</h1>
    <form method="post" action="${pageContext.request.contextPath}/orders/add">
        <div class="form-group"><label>Customer *</label><select name="userId" class="form-control" required>
        <option value="">Select Customer</option>
        <% if (users != null) for (User u : users) { %>
        <option value="<%= u.getId() %>"><%= u.getFullName() %> (<%= u.getEmail() %>)</option>
        <% } %></select></div>
        <div class="form-group"><label>Total Amount *</label><input type="number" name="totalAmount" class="form-control" step="0.01" required></div>
        <div class="form-group"><label>Status *</label><select name="status" class="form-control" required>
        <option value="Pending">Pending</option><option value="Processing">Processing</option>
        <option value="Completed">Completed</option><option value="Cancelled">Cancelled</option></select></div>
        <div class="form-group"><label>Shipping Address</label><textarea name="shippingAddress" class="form-control"></textarea></div>
        <div class="btn-group"><button type="submit" class="btn btn-success">Create Order</button>
        <a href="${pageContext.request.contextPath}/orders/list" class="btn btn-danger">Cancel</a></div>
    </form></div></div>
</body>
</html>
