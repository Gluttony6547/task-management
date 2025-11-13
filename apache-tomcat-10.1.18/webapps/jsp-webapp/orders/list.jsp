<%@ page import="com.webapp.model.Order, java.util.List" %>
<% @SuppressWarnings("unchecked") List<Order> orders = (List<Order>) request.getAttribute("orders");
   String msg = (String) session.getAttribute("successMessage"); session.removeAttribute("successMessage"); %>
<!DOCTYPE html>
<html>
<head><title>Orders</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
    <nav><div class="container"><div class="logo">CRUD Manager</div>
    <ul class="nav-links"><li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
    <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
    <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
    <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li></ul></div></nav>

    <div class="container"><div class="content"><h1>Order Management</h1>
    <% if (msg != null) { %><div class="alert alert-success"><%= msg %></div><% } %>
    <a href="${pageContext.request.contextPath}/orders/add" class="btn btn-success" style="margin-bottom:2rem;">Create New Order</a>
    <% if (orders != null && !orders.isEmpty()) { %>
    <div class="table-responsive"><table><thead><tr><th>ID</th><th>Customer</th><th>Amount</th><th>Status</th><th>Date</th><th>Actions</th></tr></thead><tbody>
    <% for (Order order : orders) { %>
    <tr><td><%= order.getId() %></td><td><%= order.getUserName() != null ? order.getUserName() : "User #" + order.getUserId() %></td>
    <td>$<%= order.getTotalAmount() %></td>
    <td><span class="badge <%= order.getStatus().equals("Completed") ? "badge-success" : (order.getStatus().equals("Pending") ? "badge-warning" : "badge-info") %>"><%= order.getStatus() %></span></td>
    <td><%= order.getCreatedAt() %></td>
    <td><div class="btn-group">
    <a href="${pageContext.request.contextPath}/orders/view?id=<%= order.getId() %>" class="btn btn-info btn-sm">View</a>
    <a href="${pageContext.request.contextPath}/orders/edit?id=<%= order.getId() %>" class="btn btn-warning btn-sm">Edit</a>
    <form method="post" action="${pageContext.request.contextPath}/orders/delete" style="display:inline;" onsubmit="return confirm('Delete?');">
    <input type="hidden" name="id" value="<%= order.getId() %>">
    <button type="submit" class="btn btn-danger btn-sm">Delete</button></form></div></td></tr>
    <% } %></tbody></table></div>
    <% } else { %><div class="empty-state"><h3>No orders</h3></div><% } %>
    </div></div>
</body>
</html>
