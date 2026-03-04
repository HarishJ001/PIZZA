<%@ page contentType="text/html;charset=UTF-8" import="java.util.*,com.java.pizz.bean.*,com.java.pizz.dao.*" %>
<%  if(session.getAttribute("userId")==null||!"A".equals(session.getAttribute("userType")))
    { response.sendRedirect(request.getContextPath()+"/index.jsp"); return; }
    List<PizzaOrder> orders = new OrderDAO().getAllOrders(); %>
<!DOCTYPE html>
<html>
<head><title>All Orders</title>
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
  select{padding:5px;border-radius:4px;border:1px solid #ccc}
  button{padding:6px 12px;background:#28a745;color:#fff;border:none;border-radius:4px;cursor:pointer}
</style>
</head>
<body>
<nav><h1>🍕 Admin – Orders</h1>
  <div><a href="dashboard.jsp">Dashboard</a><a href="${pageContext.request.contextPath}/LogoutServlet">Logout</a></div>
</nav>
<h2>All Orders</h2>
<table>
  <tr><th>Order ID</th><th>User ID</th><th>Store ID</th><th>Total (₹)</th><th>Status</th><th>Update Status</th></tr>
  <% for(PizzaOrder o : orders) { %>
  <tr>
    <td><%= o.getOrderId() %></td>
    <td><%= o.getUserId() %></td>
    <td><%= o.getStoreId() %></td>
    <td>₹<%= String.format("%.2f", o.getTotalPrice()) %></td>
    <td><span class="<%= o.getOrderStatus() %>"><%= o.getOrderStatus() %></span></td>
    <td>
      <form method="post" action="${pageContext.request.contextPath}/OrderServlet" style="display:inline-flex;gap:6px">
        <input type="hidden" name="action" value="updateStatus">
        <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
        <select name="orderStatus">
          <option>Pending</option><option>Confirmed</option><option>Delivered</option><option>Cancelled</option>
        </select>
        <button type="submit">Update</button>
      </form>
    </td>
  </tr>
  <% } %>
</table>
</body>
</html>
