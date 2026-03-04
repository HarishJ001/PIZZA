<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%  if(session.getAttribute("userId")==null||!"A".equals(session.getAttribute("userType")))
    { response.sendRedirect(request.getContextPath()+"/index.jsp"); return; } %>
<!DOCTYPE html>
<html>
<head><title>Admin Dashboard</title>
<style>
  *{box-sizing:border-box;margin:0;padding:0;font-family:Arial,sans-serif}
  body{background:#f5f5f5}
  nav{background:#f04e23;color:#fff;padding:14px 28px;display:flex;justify-content:space-between;align-items:center}
  nav h1{font-size:20px} nav a{color:#fff;text-decoration:none;margin-left:18px;font-size:14px}
  .cards{display:flex;gap:24px;padding:40px;flex-wrap:wrap;justify-content:center}
  .card{background:#fff;border-radius:12px;padding:32px 40px;text-align:center;width:200px;
        box-shadow:0 4px 12px rgba(0,0,0,.1);text-decoration:none;color:#333;transition:.2s}
  .card:hover{transform:translateY(-4px);box-shadow:0 8px 20px rgba(0,0,0,.15)}
  .card .icon{font-size:40px;margin-bottom:12px} .card h3{color:#f04e23}
</style>
</head>
<body>
<nav>
  <h1>🍕 Pizza Admin Panel</h1>
  <div>Welcome, <%= session.getAttribute("userId") %>
    <a href="${pageContext.request.contextPath}/LogoutServlet">Logout</a>
  </div>
</nav>
<div class="cards">
  <a class="card" href="${pageContext.request.contextPath}/admin/foodList.jsp">
    <div class="icon">🍕</div><h3>Manage Food</h3><p>Add / Edit / Delete items</p>
  </a>
  <a class="card" href="${pageContext.request.contextPath}/admin/storeList.jsp">
    <div class="icon">🏪</div><h3>Manage Stores</h3><p>Add / Edit / Delete stores</p>
  </a>
  <a class="card" href="${pageContext.request.contextPath}/admin/orderList.jsp">
    <div class="icon">📦</div><h3>All Orders</h3><p>View &amp; update order status</p>
  </a>
</div>
</body>
</html>
