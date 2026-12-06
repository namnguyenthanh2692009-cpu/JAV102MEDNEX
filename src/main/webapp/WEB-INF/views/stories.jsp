<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html lang="vi"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Góc sức khỏe | MEDNEX</title>
<link rel="preload" href="${pageContext.request.contextPath}/assets/fonts/cormorant-garamond-latin-500-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/mednex-luxe.css">
<script>document.documentElement.className+=' js'</script>
</head>
<body class="mednex-public mn-inner-page"><%@ include file="/WEB-INF/views/common/header.jspf" %>
<main><section class="mn-page-banner"><div class="public-container mn-page-banner-inner"><div><span class="mn-breadcrumb"><a href="${pageContext.request.contextPath}/">Trang chủ</a> / Góc sức khỏe</span><div class="public-eyebrow"><i></i> MEDNEX HEALTHCARE</div><h1>Góc sức khỏe</h1><p>Những câu chuyện truyền cảm hứng chăm sóc sức khỏe</p></div><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt="Đội ngũ y tế MEDNEX"></div></section>
<section class="stories-section public-section" id="stories"><div class="public-container">
 <div class="section-top reveal"><div><div class="public-eyebrow"><i></i> PATIENT STORIES</div><h2>Câu chuyện nhỏ,<br><em>niềm tin lớn.</em></h2></div><p>Mỗi hành trình chăm sóc sức khỏe đều đáng được lắng nghe. Đây là các thẻ nội dung minh họa cho khu vực câu chuyện khách hàng.</p></div>
 <div class="story-grid">
  <article class="story-card story-feature reveal"><div class="story-image story-img-one"><span>CHIA SẺ HÀNH TRÌNH</span></div><div class="story-body"><small>HÀNH TRÌNH SỨC KHỎE · 5 PHÚT ĐỌC</small><h3>Chủ động thăm khám – an tâm hơn mỗi ngày</h3><p>Một câu chuyện minh họa về việc lắng nghe cơ thể và chủ động tìm kiếm tư vấn y tế khi cần.</p><a href="${pageContext.request.contextPath}/booking">Tìm hiểu thêm </a></div></article>
  <article class="story-card reveal"><div class="story-image story-img-two"><span>GÓC GIA ĐÌNH</span></div><div class="story-body"><small>CHĂM SÓC GIA ĐÌNH</small><h3>Cùng gia đình xây dựng thói quen khám định kỳ</h3><p>Những bước nhỏ giúp cả nhà quan tâm đến sức khỏe thường xuyên hơn.</p><a href="${pageContext.request.contextPath}/booking">Tìm hiểu thêm </a></div></article>
  <article class="story-card reveal"><div class="story-image story-img-three"><span>CHĂM SÓC TẬN TÂM</span></div><div class="story-body"><small>TRẢI NGHIỆM KHÁCH HÀNG</small><h3>Được lắng nghe là khởi đầu của sự an tâm</h3><p>Trải nghiệm chăm sóc sức khỏe nên bắt đầu từ sự thấu hiểu và giao tiếp rõ ràng.</p><a href="${pageContext.request.contextPath}/booking">Tìm hiểu thêm </a></div></article>
 </div>
 <p class="demo-note">Nội dung câu chuyện trên là ví dụ minh họa giao diện, không phải lời chứng thực từ bệnh nhân thật.</p>
</div></section>
</main><%@ include file="/WEB-INF/views/common/footer.jspf" %><%@ include file="/WEB-INF/views/common/chatbox.jspf" %><script src="${pageContext.request.contextPath}/assets/js/app.js"></script><script src="${pageContext.request.contextPath}/assets/js/mednex-ui.js"></script><script src="${pageContext.request.contextPath}/assets/js/mednex-luxe.js"></script></body></html>