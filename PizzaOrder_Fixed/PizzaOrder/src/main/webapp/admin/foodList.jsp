<%@ page contentType="text/html;charset=UTF-8" import="java.util.*,com.java.pizz.bean.*,com.java.pizz.dao.*" %>
<%  if(session.getAttribute("userId")==null||!"A".equals(session.getAttribute("userType")))
    { response.sendRedirect(request.getContextPath()+"/index.jsp"); return; }
    List<FoodItem> foods = new FoodDAO().getAllFood(); %>
<!DOCTYPE html>
<html>
<head><title>Food Management</title>
<style>
  *{box-sizing:border-box;margin:0;padding:0;font-family:Arial}
  body{background:#f5f5f5}
  nav{background:#f04e23;color:#fff;padding:14px 28px;display:flex;justify-content:space-between}
  nav a{color:#fff;text-decoration:none;margin-left:16px}
  h2{padding:24px 28px 8px;color:#333}
  table{width:calc(100% - 56px);margin:0 28px;border-collapse:collapse;background:#fff;border-radius:8px;overflow:hidden;box-shadow:0 2px 8px rgba(0,0,0,.1)}
  th{background:#f04e23;color:#fff;padding:12px 14px;text-align:left}
  td{padding:11px 14px;border-bottom:1px solid #eee}
  tr:last-child td{border-bottom:none}
  .badge{padding:3px 8px;border-radius:12px;font-size:12px}
  .veg{background:#d4edda;color:#155724} .nonveg{background:#f8d7da;color:#721c24}
  .btn{padding:6px 12px;border:none;border-radius:4px;cursor:pointer;font-size:13px}
  .del{background:#dc3545;color:#fff} .edt{background:#ffc107;color:#333}
  .add-form{background:#fff;margin:20px 28px;padding:20px;border-radius:8px;box-shadow:0 2px 8px rgba(0,0,0,.1)}
  .add-form h3{margin-bottom:14px;color:#f04e23}
  .add-form .row{display:flex;gap:12px;flex-wrap:wrap}
  .add-form input,.add-form select{padding:8px;border:1px solid #ccc;border-radius:6px;font-size:14px;flex:1;min-width:120px}
  .add-form button{padding:9px 20px;background:#f04e23;color:#fff;border:none;border-radius:6px;cursor:pointer}
</style>
</head>
<body>
<nav><h1>🍕 Admin – Food Management</h1>
  <div><a href="dashboard.jsp">Dashboard</a><a href="${pageContext.request.contextPath}/LogoutServlet">Logout</a></div>
</nav>

<!-- Add Food Form -->
<div class="add-form">
  <h3>Add New Food Item</h3>
  <form method="post" action="${pageContext.request.contextPath}/FoodServlet">
    <input type="hidden" name="action" value="add">
    <div class="row">
      <input name="foodName" placeholder="Food Name" required>
      <select name="foodType"><option value="Veg">Veg</option><option value="Non-Veg">Non-Veg</option></select>
      <select name="foodSize"><option value="Small">Small</option><option value="Medium">Medium</option><option value="Large">Large</option></select>
      <input name="quantity" type="number" placeholder="Qty" min="0" required>
      <input name="price" type="number" step="0.01" placeholder="Price (₹)" required>
      <button type="submit">Add Item</button>
    </div>
  </form>
</div>

<h2>All Food Items</h2>
<table>
  <tr><th>Food ID</th><th>Name</th><th>Type</th><th>Size</th><th>Qty</th><th>Price</th><th>Actions</th></tr>
  <% for(FoodItem f : foods) { %>
  <tr>
    <td><%= f.getFoodId() %></td>
    <td><%= f.getFoodName() %></td>
    <td><span class="badge <%= "Veg".equals(f.getFoodType()) ? "veg" : "nonveg" %>"><%= f.getFoodType() %></span></td>
    <td><%= f.getFoodSize() %></td>
    <td><%= f.getQuantity() %></td>
    <td>₹<%= String.format("%.2f", f.getPrice()) %></td>
    <td>
      <form method="post" action="${pageContext.request.contextPath}/FoodServlet" style="display:inline">
        <input type="hidden" name="action" value="delete">
        <input type="hidden" name="foodId" value="<%= f.getFoodId() %>">
        <button class="btn del" onclick="return confirm('Delete this item?')">Delete</button>
      </form>
    </td>
  </tr>
  <% } %>
</table>
</body>
</html>
