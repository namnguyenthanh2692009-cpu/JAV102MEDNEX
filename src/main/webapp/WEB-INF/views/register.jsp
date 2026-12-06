<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html lang="vi"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Đăng ký | MEDNEX</title><link rel="preload" href="${pageContext.request.contextPath}/assets/fonts/cormorant-garamond-latin-500-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/mednex-luxe.css">
<script>document.documentElement.className+=' js'</script>
</head>
<body class="auth-page"><div class="mn-auth-visual" aria-hidden="true"><div class="mn-auth-visual-copy"><span>MEDNEX HEALTHCARE</span><h2>Sức khỏe của bạn,<br>ưu tiên của chúng tôi.</h2><p>Một trải nghiệm chăm sóc sức khỏe thân thiện và thuận tiện hơn mỗi ngày.</p></div><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt=""></div><div class="auth-layout"><a class="brand auth-brand" href="${pageContext.request.contextPath}/"><span>MEDNEX</span></a>
<div class="auth-card"><div class="eyebrow">TẠO TÀI KHOẢN MỚI</div><h1>Đăng ký</h1><p class="muted">Điền thông tin để tạo tài khoản bệnh nhân.</p>
<% if (request.getAttribute("authError") != null) { %><div class="notice auth-error"><%= util.Html.escape(request.getAttribute("authError")) %></div><% } %>
<% if (session.getAttribute("authSuccess") != null) { %><div class="notice auth-success"><%= util.Html.escape(session.getAttribute("authSuccess")) %></div><% session.removeAttribute("authSuccess"); } %>
<form action="${pageContext.request.contextPath}/register" method="post">
<label>Họ và tên</label><input type="text" name="fullname" maxlength="100" value="<%= util.Html.escape(request.getAttribute("inputName")) %>" placeholder="Nguyễn Văn A" required>
<label>Email</label><input type="email" name="email" maxlength="150" value="<%= util.Html.escape(request.getAttribute("inputEmail")) %>" placeholder="name@example.com" required>
<label>Mật khẩu</label><input type="password" name="password" minlength="8" maxlength="128" placeholder="Tạo mật khẩu" required>
<label>Xác nhận mật khẩu</label><input type="password" name="confirmPassword" minlength="8" maxlength="128" placeholder="Nhập lại mật khẩu" required>
<button class="btn btn-primary btn-block" name="action" value="đăng ký">Tạo tài khoản </button></form>
<div class="auth-switch">Đã có tài khoản? <a href="${pageContext.request.contextPath}/login.jsp">Đăng nhập</a></div></div><a class="back-link" href="${pageContext.request.contextPath}/">Quay lại trang chủ</a></div></body></html>
