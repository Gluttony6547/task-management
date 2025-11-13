<%@ page import="com.webapp.model.Order, com.webapp.model.User, java.util.List" %>
<% Order order = (Order) request.getAttribute("order");
   @SuppressWarnings("unchecked") List<User> users = (List<User>) request.getAttribute("users"); %>
<!DOCTYPE html>
<html>
<head><title>Edit Order</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
    <nav><div class="container"><div class="logo">CRUD Manager</div>
    <ul class="nav-links"><li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
    <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
    <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
    <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li></ul></div></nav>

    <div class="container"><div class="content"><h1>Edit Order</h1>
    <form method="post" action="${pageContext.request.contextPath}/orders/update">
        <input type="hidden" name="id" value="<%= order.getId() %>">
        <div class="form-group"><label>Customer *</label><select name="userId" class="form-control" required>
        <% if (users != null) for (User u : users) { %>
        <option value="<%= u.getId() %>" <%= u.getId() == order.getUserId() ? "selected" : "" %>><%= u.getFullName() %></option>
        <% } %></select></div>
        <div class="form-group"><label>Total Amount *</label><input type="number" name="totalAmount" class="form-control" step="0.01" value="<%= order.getTotalAmount() %>" required></div>
        <div class="form-group"><label>Status *</label><select name="status" class="form-control" required>
        <option value="Pending" <%= order.getStatus().equals("Pending") ? "selected" : "" %>>Pending</option>
        <option value="Processing" <%= order.getStatus().equals("Processing") ? "selected" : "" %>>Processing</option>
        <option value="Completed" <%= order.getStatus().equals("Completed") ? "selected" : "" %>>Completed</option>
        <option value="Cancelled" <%= order.getStatus().equals("Cancelled") ? "selected" : "" %>>Cancelled</option></select></div>
        <div class="form-group"><label>Shipping Address</label><textarea name="shippingAddress" class="form-control"><%= order.getShippingAddress() != null ? order.getShippingAddress() : "" %></textarea></div>
        <div class="btn-group"><button type="submit" class="btn btn-success">Update</button>
        <a href="${pageContext.request.contextPath}/orders/list" class="btn btn-danger">Cancel</a></div>
    </form></div></div>
</body>
</html>
