
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập Admin - MEDNEX</title>
    <link rel="preload" href="${pageContext.request.contextPath}/assets/fonts/cormorant-garamond-latin-500-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/mednex-luxe.css">
<script>document.documentElement.className+=' js'</script>
</head>
<body class="mn-admin-auth"><div class="mn-admin-login-shell"><div class="mn-admin-login-intro"><span>MEDNEX / WORKSPACE</span><h1>Quản trị y tế<br>trong một không gian.</h1><p>Đăng nhập dành cho quản trị viên đã được cấp quyền.</p></div><div class="mn-admin-login-form">
    <h2>MEDNEX ADMIN</h2>

    <% if (request.getAttribute("error") != null) { %>
        <p class="login-error">${error}</p>
    <% } %>

    <form action="${pageContext.request.contextPath}/admin/login"
          method="post">
        <input type="email" name="email"
               placeholder="Email Admin" required>
        <br><br>

        <input type="password" name="password"
               placeholder="Mật khẩu" required>
        <br><br>

        <button type="submit">Đăng nhập Admin</button>
    </form>
</div></div></body>
</html>
