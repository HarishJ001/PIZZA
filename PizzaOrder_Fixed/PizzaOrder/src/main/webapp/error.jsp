<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html><head><title>Error</title>
<style>body{background:#f04e23;display:flex;align-items:center;justify-content:center;min-height:100vh;font-family:Arial}
.card{background:#fff;border-radius:12px;padding:40px;text-align:center}
h2{color:red}a{color:#f04e23}</style></head>
<body><div class="card"><h2>⚠ An error occurred</h2><p><%= exception != null ? exception.getMessage() : "Page not found." %></p>
<a href="index.jsp">Back to Home</a></div></body></html>
