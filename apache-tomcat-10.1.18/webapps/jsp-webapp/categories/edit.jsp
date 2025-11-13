<%@ page import="com.webapp.model.Category" %>
<% Category cat = (Category) request.getAttribute("category"); %>
<!DOCTYPE html>
<html>
<head><title>Edit Category</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
    <nav><div class="container"><div class="logo">CRUD Manager</div>
    <ul class="nav-links"><li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
    <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
    <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
    <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li></ul></div></nav>

    <div class="container"><div class="content"><h1>Edit Category</h1>
    <form method="post" action="${pageContext.request.contextPath}/categories/update">
        <input type="hidden" name="id" value="<%= cat.getId() %>">
        <div class="form-group"><label>Name *</label><input type="text" name="name" class="form-control" value="<%= cat.getName() %>" required></div>
        <div class="form-group"><label>Description</label><textarea name="description" class="form-control"><%= cat.getDescription() != null ? cat.getDescription() : "" %></textarea></div>
        <div class="btn-group"><button type="submit" class="btn btn-success">Update</button>
        <a href="${pageContext.request.contextPath}/categories/list" class="btn btn-danger">Cancel</a></div>
    </form></div></div>
</body>
</html>
