<%@ page import="com.webapp.model.Product" %>
<% Product product = (Product) request.getAttribute("product"); %>
<!DOCTYPE html>
<html>
<head><title>Edit Product</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
    <nav><div class="container"><div class="logo">CRUD Manager</div>
    <ul class="nav-links"><li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
    <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
    <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
    <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li></ul></div></nav>

    <div class="container"><div class="content"><h1>Edit Product</h1>
    <form method="post" action="${pageContext.request.contextPath}/products/update">
        <input type="hidden" name="id" value="<%= product.getId() %>">
        <div class="form-group"><label>Product Name *</label><input type="text" name="name" class="form-control" value="<%= product.getName() %>" required></div>
        <div class="form-group"><label>Description</label><textarea name="description" class="form-control"><%= product.getDescription() != null ? product.getDescription() : "" %></textarea></div>
        <div class="form-group"><label>Price *</label><input type="number" name="price" class="form-control" step="0.01" value="<%= product.getPrice() %>" required></div>
        <div class="form-group"><label>Category</label><input type="text" name="category" class="form-control" value="<%= product.getCategory() %>"></div>
        <div class="form-group"><label>Stock Quantity *</label><input type="number" name="stockQuantity" class="form-control" value="<%= product.getStockQuantity() %>" required></div>
        <div class="form-group"><label>Image URL</label><input type="url" name="imageUrl" class="form-control" value="<%= product.getImageUrl() != null ? product.getImageUrl() : "" %>"></div>
        <div class="btn-group"><button type="submit" class="btn btn-success">Update Product</button>
        <a href="${pageContext.request.contextPath}/products/list" class="btn btn-danger">Cancel</a></div>
    </form></div></div>
</body>
</html>
