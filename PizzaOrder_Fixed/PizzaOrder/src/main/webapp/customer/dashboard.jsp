<%@ page contentType="text/html;charset=UTF-8" import="java.util.*,com.java.pizz.bean.*,com.java.pizz.dao.*" %>
<%  if(session.getAttribute("userId")==null||!"C".equals(session.getAttribute("userType")))
    { response.sendRedirect(request.getContextPath()+"/index.jsp"); return; }
    List<FoodItem> foods = new FoodDAO().getAllFood(); %>
<!DOCTYPE html>
<html>
<head><title>Menu – Pizza Order</title>
<style>
  *{box-sizing:border-box;margin:0;padding:0;font-family:Arial}
  body{background:#f5f5f5}
  nav{background:#f04e23;color:#fff;padding:14px 28px;display:flex;justify-content:space-between;align-items:center}
  nav a{color:#fff;text-decoration:none;margin-left:16px;font-size:14px}
  h2{padding:24px 28px 12px;color:#333}
  .grid{display:flex;flex-wrap:wrap;gap:20px;padding:0 28px 32px}
  .item{background:#fff;border-radius:10px;padding:20px;width:220px;box-shadow:0 2px 8px rgba(0,0,0,.1)}
  .item h3{color:#f04e23;margin-bottom:6px}
  .item p{font-size:13px;color:#666;margin-bottom:4px}
  .price{font-size:18px;font-weight:bold;margin:8px 0}
  .badge{padding:3px 8px;border-radius:10px;font-size:11px;margin-bottom:10px;display:inline-block}
  .Veg{background:#d4edda;color:#155724} .Non-Veg{background:#f8d7da;color:#721c24}
  input[type=number]{width:60px;padding:6px;border:1px solid #ccc;border-radius:4px}
  button{padding:7px 14px;background:#f04e23;color:#fff;border:none;border-radius:6px;cursor:pointer;font-size:13px}
</style>
</head>
<body>
<nav>
  <h1>🍕 Pizza Menu</h1>
  <div>
    Hi, <%= session.getAttribute("userId") %>
    <a href="cart.jsp">🛒 Cart</a>
    <a href="myOrders.jsp">📦 My Orders</a>
    <a href="${pageContext.request.contextPath}/LogoutServlet">Logout</a>
  </div>
</nav>
<h2>Our Menu</h2>
<div class="grid">
  <% for(FoodItem f : foods) { %>
  <div class="item">
    <h3><%= f.getFoodName() %></h3>
    <span class="badge <%= f.getFoodType().replace("-","") %>"><%= f.getFoodType() %></span>
    <p>Size: <%= f.getFoodSize() %></p>
    <p>Stock: <%= f.getQuantity() %></p>
    <div class="price">₹<%= String.format("%.2f", f.getPrice()) %></div>
    <form method="post" action="${pageContext.request.contextPath}/CartServlet" style="display:flex;gap:8px;align-items:center">
      <input type="hidden" name="action" value="add">
      <input type="hidden" name="foodId" value="<%= f.getFoodId() %>">
      <input type="number" name="quantity" value="1" min="1" max="<%= f.getQuantity() %>">
      <button type="submit">Add to Cart</button>
    </form>
  </div>
  <% } %>
</div>
</body>
</html>
