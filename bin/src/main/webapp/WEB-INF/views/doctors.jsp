<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html lang="vi"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Đội ngũ bác sĩ | MEDNEX</title>
<link rel="preload" href="${pageContext.request.contextPath}/assets/fonts/cormorant-garamond-latin-500-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/mednex-luxe.css">
<script>document.documentElement.className+=' js'</script>
</head>
<body class="mednex-public mn-inner-page"><%@ include file="/WEB-INF/views/common/header.jspf" %>
<main><section class="mn-page-banner"><div class="public-container mn-page-banner-inner"><div><span class="mn-breadcrumb"><a href="${pageContext.request.contextPath}/">Trang chủ</a> / Đội ngũ bác sĩ</span><div class="public-eyebrow"><i></i> MEDNEX HEALTHCARE</div><h1>Đội ngũ bác sĩ</h1><p>Lắng nghe và đồng hành cùng bạn</p></div><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt="Đội ngũ y tế MEDNEX"></div></section>
<section class="doctors-section public-section" id="doctors"><div class="public-container doctors-layout">
 <div class="doctors-photo reveal"><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt="Bác sĩ MEDNEX"><div class="doctor-stamp"><b>MEDNEX</b><small>CARE TEAM</small></div></div>
 <div class="doctors-copy reveal"><div class="public-eyebrow"><i></i> OUR MEDICAL TEAM</div><h2>Chuyên môn vững vàng.<br><em>Tận tâm trong từng trải nghiệm.</em></h2><p>Đội ngũ bác sĩ và nhân viên y tế là một phần quan trọng trong hành trình chăm sóc sức khỏe. Hãy chọn chuyên khoa phù hợp để gửi yêu cầu đặt lịch.</p>
  <div class="doctor-mini-list"><div><b>Đội ngũ đa chuyên khoa</b><small>Hỗ trợ nhu cầu khám đa dạng</small></div><div><b>Lắng nghe và đồng hành</b><small>Chú trọng trải nghiệm người bệnh</small></div></div>
  <a class="primary-cta" href="${pageContext.request.contextPath}/booking">Đặt lịch với bác sĩ </a>
 </div>
</div></section>
</main><%@ include file="/WEB-INF/views/common/footer.jspf" %><%@ include file="/WEB-INF/views/common/chatbox.jspf" %><script src="${pageContext.request.contextPath}/assets/js/app.js"></script><script src="${pageContext.request.contextPath}/assets/js/mednex-ui.js"></script><script src="${pageContext.request.contextPath}/assets/js/mednex-luxe.js"></script></body></html>