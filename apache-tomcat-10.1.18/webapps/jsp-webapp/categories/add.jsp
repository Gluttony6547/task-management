<!DOCTYPE html>
<html>
<head><title>Add Category</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
    <nav><div class="container"><div class="logo">CRUD Manager</div>
    <ul class="nav-links"><li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/users/list">Users</a></li>
    <li><a href="${pageContext.request.contextPath}/products/list">Products</a></li>
    <li><a href="${pageContext.request.contextPath}/categories/list">Categories</a></li>
    <li><a href="${pageContext.request.contextPath}/orders/list">Orders</a></li></ul></div></nav>

    <div class="container"><div class="content"><h1>Add Category</h1>
    <form method="post" action="${pageContext.request.contextPath}/categories/add">
        <div class="form-group"><label>Name *</label><input type="text" name="name" class="form-control" required></div>
        <div class="form-group"><label>Description</label><textarea name="description" class="form-control"></textarea></div>
        <div class="btn-group"><button type="submit" class="btn btn-success">Create</button>
        <a href="${pageContext.request.contextPath}/categories/list" class="btn btn-danger">Cancel</a></div>
    </form></div></div>
</body>
</html>
