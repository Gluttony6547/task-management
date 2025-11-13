<%@ page import="com.webapp.model.Category, java.util.List" %>
<% @SuppressWarnings("unchecked") List<Category> categories = (List<Category>) request.getAttribute("categories");
   String msg = (String) session.getAttribute("successMessage"); session.removeAttribute("successMessage"); %>
<!DOCTYPE html>
<html>
<head><title>Categories</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
    <nav><div class="container"><div class="logo">CRUD Manager</div>
    <ul class="nav-links"><li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
    <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
    <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
    <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li></ul></div></nav>

    <div class="container"><div class="content"><h1>Category Management</h1>
    <% if (msg != null) { %><div class="alert alert-success"><%= msg %></div><% } %>
    <a href="${pageContext.request.contextPath}/categories/add" class="btn btn-success" style="margin-bottom:2rem;">Add New Category</a>
    <% if (categories != null && !categories.isEmpty()) { %>
    <div class="table-responsive"><table><thead><tr><th>ID</th><th>Name</th><th>Description</th><th>Actions</th></tr></thead><tbody>
    <% for (Category cat : categories) { %>
    <tr><td><%= cat.getId() %></td><td><%= cat.getName() %></td><td><%= cat.getDescription() %></td>
    <td><div class="btn-group">
    <a href="${pageContext.request.contextPath}/categories/edit?id=<%= cat.getId() %>" class="btn btn-warning btn-sm">Edit</a>
    <form method="post" action="${pageContext.request.contextPath}/categories/delete" style="display:inline;" onsubmit="return confirm('Delete?');">
    <input type="hidden" name="id" value="<%= cat.getId() %>">
    <button type="submit" class="btn btn-danger btn-sm">Delete</button></form></div></td></tr>
    <% } %></tbody></table></div>
    <% } else { %><div class="empty-state"><h3>No categories</h3></div><% } %>
    </div></div>
</body>
</html>
