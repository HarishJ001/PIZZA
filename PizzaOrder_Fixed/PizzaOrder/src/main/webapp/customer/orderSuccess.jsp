<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Order Placed</title>
<style>
  body{background:#f04e23;display:flex;align-items:center;justify-content:center;min-height:100vh;font-family:Arial}
  .card{background:#fff;border-radius:12px;padding:40px;text-align:center;width:380px}
  h2{color:#27ae60} .oid{font-size:24px;font-weight:bold;color:#f04e23;margin:12px 0}
  a{display:inline-block;margin:8px;padding:10px 20px;border-radius:6px;text-decoration:none;color:#fff}
  .a1{background:#f04e23} .a2{background:#333}
</style>
</head>
<body>
<div class="card">
  <div style="font-size:60px">✅</div>
  <h2>Order Placed Successfully!</h2>
  <p>Your Order ID:</p>
  <div class="oid"><%= request.getAttribute("orderId") %></div>
  <p>We will notify you once your order is confirmed.</p>
  <a class="a1" href="dashboard.jsp">Continue Shopping</a>
  <a class="a2" href="myOrders.jsp">View My Orders</a>
</div>
</body>
</html>
