<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Pizza Order System – Login</title>
  <style>
    * { box-sizing:border-box; margin:0; padding:0; font-family:Arial,sans-serif; }
    body { background:#f04e23; display:flex; align-items:center; justify-content:center; min-height:100vh; }
    .card { background:#fff; border-radius:12px; padding:40px; width:360px; box-shadow:0 8px 24px rgba(0,0,0,.25); }
    h2 { text-align:center; color:#f04e23; margin-bottom:24px; }
    label { display:block; font-size:13px; color:#555; margin-bottom:4px; }
    input { width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; margin-bottom:16px; font-size:14px; }
    button { width:100%; padding:11px; background:#f04e23; color:#fff; border:none; border-radius:6px; font-size:15px; cursor:pointer; }
    button:hover { background:#c93d18; }
    .error { color:red; font-size:13px; margin-bottom:12px; text-align:center; }
    .link { text-align:center; margin-top:14px; font-size:13px; }
    .link a { color:#f04e23; text-decoration:none; }
  </style>
</head>
<body>
<div class="card">
  <h2>🍕 Pizza Order System</h2>
  <% String err = (String) request.getAttribute("error");
     if (err != null) { %><div class="error"><%= err %></div><% } %>
  <form method="post" action="LoginServlet">
    <label>User ID</label>
    <input type="text" name="userId" placeholder="e.g. AD1001" required>
    <label>Password</label>
    <input type="password" name="password" required>
    <button type="submit">Login</button>
  </form>
  <div class="link">New customer? <a href="register.jsp">Register here</a></div>
</div>
</body>
</html>
