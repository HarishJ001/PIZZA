<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Register – Pizza Order</title>
  <style>
    * { box-sizing:border-box; margin:0; padding:0; font-family:Arial,sans-serif; }
    body { background:#f04e23; display:flex; align-items:center; justify-content:center; min-height:100vh; padding:20px; }
    .card { background:#fff; border-radius:12px; padding:36px; width:460px; box-shadow:0 8px 24px rgba(0,0,0,.25); }
    h2 { text-align:center; color:#f04e23; margin-bottom:22px; }
    label { display:block; font-size:13px; color:#555; margin-bottom:3px; }
    input,select { width:100%; padding:9px; border:1px solid #ccc; border-radius:6px; margin-bottom:13px; font-size:14px; }
    .row { display:flex; gap:12px; }
    .row > div { flex:1; }
    button { width:100%; padding:11px; background:#f04e23; color:#fff; border:none; border-radius:6px; font-size:15px; cursor:pointer; }
    .error { color:red; font-size:13px; margin-bottom:10px; }
    .link { text-align:center; margin-top:12px; font-size:13px; }
    .link a { color:#f04e23; text-decoration:none; }
  </style>
</head>
<body>
<div class="card">
  <h2>🍕 Create Account</h2>
  <% String err=(String)request.getAttribute("error"); if(err!=null){ %><div class="error"><%= err %></div><% } %>
  <form method="post" action="RegisterServlet">
    <div class="row">
      <div><label>First Name</label><input name="firstName" required></div>
      <div><label>Last Name</label><input name="lastName" required></div>
    </div>
    <label>Gender</label>
    <select name="gender"><option value="M">Male</option><option value="F">Female</option></select>
    <label>Address Line 1</label><input name="addressLine1" required>
    <label>Address Line 2</label><input name="addressLine2">
    <div class="row">
      <div><label>City</label><input name="city" required></div>
      <div><label>State</label><input name="state" required></div>
    </div>
    <label>Zip Code</label><input name="zipCode" required>
    <label>Email</label><input type="email" name="email" required>
    <label>Phone</label><input name="phoneNumber" required>
    <label>Password</label><input type="password" name="password" required>
    <button type="submit">Register</button>
  </form>
  <div class="link"><a href="index.jsp">Back to Login</a></div>
</div>
</body>
</html>
