<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html lang="vi"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Đăng nhập | MEDNEX</title><link rel="preload" href="${pageContext.request.contextPath}/assets/fonts/cormorant-garamond-latin-500-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/mednex-luxe.css">
<script>document.documentElement.className+=' js'</script>
</head>
<body class="auth-page"><div class="mn-auth-visual" aria-hidden="true"><div class="mn-auth-visual-copy"><span>MEDNEX HEALTHCARE</span><h2>Sức khỏe của bạn,<br>ưu tiên của chúng tôi.</h2><p>Một trải nghiệm chăm sóc sức khỏe thân thiện và thuận tiện hơn mỗi ngày.</p></div><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt=""></div><div class="auth-layout"><a class="brand auth-brand" href="${pageContext.request.contextPath}/"><span>MEDNEX</span></a>
<div class="auth-card"><div class="eyebrow">CHÀO MỪNG TRỞ LẠI</div><h1>Đăng nhập</h1><p class="muted">Đăng nhập để tiếp tục sử dụng hệ thống.</p>
<% if (request.getAttribute("authError") != null) { %><div class="notice auth-error"><%= util.Html.escape(request.getAttribute("authError")) %></div><% } %>
<% if (session.getAttribute("authSuccess") != null) { %><div class="notice auth-success"><%= util.Html.escape(session.getAttribute("authSuccess")) %></div><% session.removeAttribute("authSuccess"); } %>
<form action="${pageContext.request.contextPath}/login" method="post">
<label>Email</label><input type="email" name="email" maxlength="150" value="<%= util.Html.escape(request.getAttribute("inputEmail")) %>" placeholder="name@example.com" required>
<label>Mật khẩu</label><input type="password" name="password" placeholder="Nhập mật khẩu" required>
<p class="muted" style="font-size:13px;margin-top:14px">Phiên đăng nhập tự kết thúc sau 30 phút không hoạt động.</p>
<button class="btn btn-primary btn-block" name="action" value="đăng nhập">Đăng nhập </button></form>
<div class="auth-switch">Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register.jsp">Đăng ký ngay</a></div></div><a class="back-link" href="${pageContext.request.contextPath}/">Quay lại trang chủ</a></div></body></html>
