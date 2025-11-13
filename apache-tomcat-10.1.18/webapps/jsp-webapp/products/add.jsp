<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add New Product</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav><div class="container"><div class="logo">CRUD Manager</div>
    <ul class="nav-links"><li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
    <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
    <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
    <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li></ul></div></nav>

    <div class="container"><div class="content"><h1>Add New Product</h1>
    <form method="post" action="${pageContext.request.contextPath}/products/add">
        <div class="form-group"><label for="name">Product Name *</label><input type="text" id="name" name="name" class="form-control" required></div>
        <div class="form-group"><label for="description">Description</label><textarea id="description" name="description" class="form-control"></textarea></div>
        <div class="form-group"><label for="price">Price *</label><input type="number" id="price" name="price" class="form-control" step="0.01" required></div>
        <div class="form-group"><label for="category">Category</label><input type="text" id="category" name="category" class="form-control"></div>
        <div class="form-group"><label for="stockQuantity">Stock Quantity *</label><input type="number" id="stockQuantity" name="stockQuantity" class="form-control" required></div>
        <div class="form-group"><label for="imageUrl">Image URL</label><input type="url" id="imageUrl" name="imageUrl" class="form-control" placeholder="https://example.com/image.jpg"></div>
        <div class="btn-group"><button type="submit" class="btn btn-success">Create Product</button>
        <a href="${pageContext.request.contextPath}/products/list" class="btn btn-danger">Cancel</a></div>
    </form></div></div>
</body>
</html>
