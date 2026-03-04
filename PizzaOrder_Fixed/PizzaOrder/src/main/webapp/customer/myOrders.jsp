<%@ page contentType="text/html;charset=UTF-8" import="java.util.*,com.java.pizz.bean.*,com.java.pizz.dao.*" %>
<%  if(session.getAttribute("userId")==null||!"C".equals(session.getAttribute("userType")))
    { response.sendRedirect(request.getContextPath()+"/index.jsp"); return; }
    String uid=(String)session.getAttribute("userId");
    List<PizzaOrder> orders = new OrderDAO().getOrdersByUser(uid); %>
<!DOCTYPE html>
<html>
<head><title>My Orders</title>
<style>
  *{box-sizing:border-box;margin:0;padding:0;font-family:Arial}
  body{background:#f5f5f5}
  nav{background:#f04e23;color:#fff;padding:14px 28px;display:flex;justify-content:space-between}
  nav a{color:#fff;text-decoration:none;margin-left:16px}
  h2{padding:24px 28px 10px;color:#333}
  table{width:calc(100% - 56px);margin:0 28px;border-collapse:collapse;background:#fff;border-radius:8px;overflow:hidden;box-shadow:0 2px 8px rgba(0,0,0,.1)}
  th{background:#f04e23;color:#fff;padding:12px} td{padding:10px 12px;border-bottom:1px solid #eee;text-align:center}
  .Pending{background:#fff3cd;color:#856404;padding:3px 8px;border-radius:10px;font-size:12px}
  .Confirmed{background:#cce5ff;color:#004085;padding:3px 8px;border-radius:10px;font-size:12px}
  .Delivered{background:#d4edda;color:#155724;padding:3px 8px;border-radius:10px;font-size:12px}
  .Cancelled{background:#f8d7da;color:#721c24;padding:3px 8px;border-radius:10px;font-size:12px}
  .btn{padding:6px 12px;background:#dc3545;color:#fff;border:none;border-radius:4px;cursor:pointer;font-size:13px}
</style>
</head>
<body>
<nav><h1>🍕 My Orders</h1>
  <div><a href="dashboard.jsp">Menu</a><a href="cart.jsp">🛒 Cart</a>
    <a href="${pageContext.request.contextPath}/LogoutServlet">Logout</a></div>
</nav>
<h2>Order History</h2>
<table>
  <tr><th>Order ID</th><th>Store</th><th>Total (₹)</th><th>Status</th><th>Action</th></tr>
  <% if(orders.isEmpty()) { %><tr><td colspan="5" style="text-align:center;padding:20px">No orders yet</td></tr>
  <% } else { for(PizzaOrder o:orders) { %>
  <tr>
    <td><%= o.getOrderId() %></td>
    <td><%= o.getStoreId() %></td>
    <td>₹<%= String.format("%.2f",o.getTotalPrice()) %></td>
    <td><span class="<%= o.getOrderStatus() %>"><%= o.getOrderStatus() %></span></td>
    <td>
      <% if("Pending".equals(o.getOrderStatus())||"Confirmed".equals(o.getOrderStatus())) { %>
      <form method="post" action="${pageContext.request.contextPath}/OrderServlet">
        <input type="hidden" name="action" value="cancel">
        <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
        <button class="btn" onclick="return confirm('Cancel this order?')">Cancel</button>
      </form>
      <% } else { %>–<% } %>
    </td>
  </tr>
  <% }} %>
</table>
</body>
</html>
