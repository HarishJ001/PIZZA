<%@ page contentType="text/html;charset=UTF-8" import="java.util.*,com.java.pizz.bean.*,com.java.pizz.dao.*" %>
<%  if(session.getAttribute("userId")==null||!"C".equals(session.getAttribute("userType")))
    { response.sendRedirect(request.getContextPath()+"/index.jsp"); return; }
    String uid = (String) session.getAttribute("userId");
    List<Cart> cartItems = new OrderDAO().getCartByUser(uid);
    double total=0; for(Cart c:cartItems) total+=c.getCost();
    List<PizzaStore> stores = new StoreDAO().getAllStores(); %>
<!DOCTYPE html>
<html>
<head><title>Cart – Pizza Order</title>
<style>
  *{box-sizing:border-box;margin:0;padding:0;font-family:Arial}
  body{background:#f5f5f5}
  nav{background:#f04e23;color:#fff;padding:14px 28px;display:flex;justify-content:space-between}
  nav a{color:#fff;text-decoration:none;margin-left:16px}
  h2{padding:24px 28px 10px;color:#333}
  table{width:calc(100%-56px);margin:0 28px;border-collapse:collapse;background:#fff;border-radius:8px;overflow:hidden;box-shadow:0 2px 8px rgba(0,0,0,.1)}
  th{background:#f04e23;color:#fff;padding:12px 14px} td{padding:10px 14px;border-bottom:1px solid #eee}
  .total{text-align:right;padding:12px 28px;font-size:18px;font-weight:bold;color:#333}
  .order-form{background:#fff;margin:20px 28px;padding:24px;border-radius:8px;box-shadow:0 2px 8px rgba(0,0,0,.1)}
  .order-form h3{color:#f04e23;margin-bottom:16px}
  .order-form label{display:block;font-size:13px;color:#555;margin-bottom:3px}
  .order-form input,.order-form select{width:100%;padding:9px;border:1px solid #ccc;border-radius:6px;margin-bottom:12px}
  .order-form button{padding:10px 28px;background:#f04e23;color:#fff;border:none;border-radius:6px;cursor:pointer;font-size:15px}
  .del{padding:6px 10px;background:#dc3545;color:#fff;border:none;border-radius:4px;cursor:pointer}
  .error{color:red;padding:0 28px 10px}
</style>
</head>
<body>
<nav><h1>🍕 My Cart</h1>
  <div><a href="dashboard.jsp">Menu</a><a href="myOrders.jsp">My Orders</a>
    <a href="${pageContext.request.contextPath}/LogoutServlet">Logout</a></div>
</nav>

<% String err=(String)request.getAttribute("error"); if(err!=null){ %><p class="error"><%= err %></p><% } %>

<h2>Cart Items</h2>
<table>
  <tr><th>Food ID</th><th>Qty</th><th>Cost (₹)</th><th>Remove</th></tr>
  <% if(cartItems.isEmpty()) { %><tr><td colspan="4" style="text-align:center;padding:20px">Cart is empty</td></tr>
  <% } else { for(Cart c:cartItems) { %>
  <tr>
    <td><%= c.getFoodId() %></td>
    <td><%= c.getQuantity() %></td>
    <td>₹<%= String.format("%.2f",c.getCost()) %></td>
    <td>
      <form method="post" action="${pageContext.request.contextPath}/CartServlet">
        <input type="hidden" name="action" value="remove">
        <input type="hidden" name="cartId" value="<%= c.getCartId() %>">
        <button class="del">✕</button>
      </form>
    </td>
  </tr>
  <% }} %>
</table>
<div class="total">Total: ₹<%= String.format("%.2f",total) %></div>

<% if(!cartItems.isEmpty()) { %>
<div class="order-form">
  <h3>Confirm Order</h3>
  <form method="post" action="${pageContext.request.contextPath}/OrderServlet">
    <input type="hidden" name="action" value="confirm">
    <input type="hidden" name="totalPrice" value="<%= total %>">
    <label>Select Store</label>
    <select name="storeId">
      <% for(PizzaStore st:stores) { %><option value="<%= st.getStoreId() %>"><%= st.getStoreName() %>, <%= st.getCity() %></option><% } %>
    </select>
    <label>Shipping Address</label><input name="shippingAddress" required>
    <label>City</label><input name="shippingCity" required>
    <label>Zip Code</label><input name="shippingZip" required>
    <label>Credit Card Number</label><input name="creditCardNumber" required>
    <button type="submit">Place Order</button>
  </form>
</div>
<% } %>
</body>
</html>
