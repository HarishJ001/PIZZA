<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Registration Successful</title>
<style>
  body{background:#f04e23;display:flex;align-items:center;justify-content:center;min-height:100vh;font-family:Arial}
  .card{background:#fff;border-radius:12px;padding:40px;text-align:center;width:360px}
  h2{color:#27ae60} p{margin:12px 0} .uid{font-size:22px;font-weight:bold;color:#f04e23}
  a{display:inline-block;margin-top:16px;padding:10px 24px;background:#f04e23;color:#fff;border-radius:6px;text-decoration:none}
</style>
</head>
<body>
<div class="card">
  <h2>✅ Registration Successful!</h2>
  <p>Your User ID is:</p>
  <div class="uid"><%= request.getAttribute("userId") %></div>
  <p>Please save this ID — you'll need it to login.</p>
  <a href="index.jsp">Go to Login</a>
</div>
</body>
</html>
