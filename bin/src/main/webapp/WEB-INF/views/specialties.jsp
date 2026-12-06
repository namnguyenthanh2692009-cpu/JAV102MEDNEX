<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html lang="vi"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Chuyên khoa | MEDNEX</title>
<link rel="preload" href="${pageContext.request.contextPath}/assets/fonts/cormorant-garamond-latin-500-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/mednex-luxe.css">
<script>document.documentElement.className+=' js'</script>
</head>
<body class="mednex-public mn-inner-page"><%@ include file="/WEB-INF/views/common/header.jspf" %>
<main><section class="mn-page-banner"><div class="public-container mn-page-banner-inner"><div><span class="mn-breadcrumb"><a href="${pageContext.request.contextPath}/">Trang chủ</a> / Chuyên khoa</span><div class="public-eyebrow"><i></i> MEDNEX HEALTHCARE</div><h1>Chuyên khoa</h1><p>Chăm sóc sức khỏe theo từng nhu cầu</p></div><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt="Đội ngũ y tế MEDNEX"></div></section>
<section class="specialty-section public-section" id="specialties"><div class="public-container">
 <div class="section-top reveal"><div><div class="public-eyebrow"><i></i> OUR SPECIALTIES</div><h2>Chăm sóc đúng nhu cầu,<br><em>đúng chuyên khoa.</em></h2></div><p>Khám phá các nhóm dịch vụ sức khỏe được thiết kế để giúp bạn chủ động chăm sóc bản thân và gia đình.</p></div>
 <div class="specialty-grid">
  <article class="specialty-card reveal"><span class="specialty-number">01</span><h3 id="tim-mach">Tim mạch</h3><p>Quan tâm sức khỏe tim mạch và kiểm tra định kỳ.</p><a href="${pageContext.request.contextPath}/booking">Đặt lịch khám </a></article>
  <article class="specialty-card reveal"><span class="specialty-number">02</span><h3 id="co-xuong-khop">Cơ xương khớp</h3><p>Thăm khám các vấn đề vận động, xương và khớp.</p><a href="${pageContext.request.contextPath}/booking">Đặt lịch khám </a></article>
  <article class="specialty-card reveal"><span class="specialty-number">03</span><h3 id="nhi-khoa">Nhi khoa</h3><p>Đồng hành cùng gia đình trong chăm sóc sức khỏe trẻ nhỏ.</p><a href="${pageContext.request.contextPath}/booking">Đặt lịch khám </a></article>
  <article class="specialty-card reveal"><span class="specialty-number">04</span><h3 id="tong-quat">Khám tổng quát</h3><p>Chủ động theo dõi sức khỏe và tầm soát định kỳ.</p><a href="${pageContext.request.contextPath}/booking">Đặt lịch khám </a></article>
 </div>
</div></section>
</main><%@ include file="/WEB-INF/views/common/footer.jspf" %><%@ include file="/WEB-INF/views/common/chatbox.jspf" %><script src="${pageContext.request.contextPath}/assets/js/app.js"></script><script src="${pageContext.request.contextPath}/assets/js/mednex-ui.js"></script><script src="${pageContext.request.contextPath}/assets/js/mednex-luxe.js"></script></body></html>