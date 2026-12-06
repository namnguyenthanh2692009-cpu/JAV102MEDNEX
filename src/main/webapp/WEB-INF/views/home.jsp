<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="theme-color" content="#0f1c2b">
  <meta name="description" content="MEDNEX – Nền tảng đặt lịch khám và tìm hiểu dịch vụ y tế dễ dàng, chủ động.">
  <title>MEDNEX — Chăm sóc sức khỏe theo cách của bạn</title>
  <link rel="preload" href="${pageContext.request.contextPath}/assets/fonts/cormorant-garamond-latin-500-normal.woff2" as="font" type="font/woff2" crossorigin>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/mednex-luxe.css">
  <script>document.documentElement.className+=' js'</script>
</head>
<body class="mednex-public mnx-home">
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<main id="main-content">

  <!-- HERO: 3 cảnh, zoom điện ảnh + chữ trượt lên theo từng dòng -->
  <section class="hero" id="hero" aria-roledescription="carousel" aria-label="Giới thiệu MEDNEX">
    <div class="hero-text">
      <div class="hero-index"><span id="heroNow">01</span><i><b id="heroBar"></b></i><span>03</span></div>
      <div class="hero-stack">
        <div class="hero-copy is-active" data-i="0">
          <div class="kicker">MEDNEX HEALTHCARE</div>
          <h1><span class="ln"><span>Chăm sóc tận tâm.</span></span><span class="ln"><span><em>Sống trọn</em> từng ngày.</span></span></h1>
          <p>Một hành trình chăm sóc sức khỏe gần gũi hơn. Tìm bác sĩ, chọn lịch khám và chủ động những điều quan trọng với bạn.</p>
          <div class="hero-actions"><a class="btn" href="${pageContext.request.contextPath}/booking">Đặt lịch khám</a><a class="link-line" href="${pageContext.request.contextPath}/pages/doctors.jsp">Đội ngũ bác sĩ</a></div>
        </div>
        <div class="hero-copy" data-i="1" aria-hidden="true">
          <div class="kicker">ĐẶT LỊCH TRỰC TUYẾN</div>
          <h2><span class="ln"><span>Chủ động</span></span><span class="ln"><span><em>lịch trình,</em></span></span><span class="ln"><span>nhẹ lòng hơn.</span></span></h2>
          <p>Không cần mất thời gian tìm kiếm. Chỉ vài bước để gửi yêu cầu đặt khám và chọn thời gian phù hợp với bạn.</p>
          <div class="hero-actions"><a class="btn" href="${pageContext.request.contextPath}/booking" tabindex="-1">Chọn lịch phù hợp</a><a class="link-line" href="#how-it-works" tabindex="-1">Cách hoạt động</a></div>
        </div>
        <div class="hero-copy" data-i="2" aria-hidden="true">
          <div class="kicker">CHUYÊN KHOA</div>
          <h2><span class="ln"><span>Quan tâm</span></span><span class="ln"><span><em>đúng cách,</em></span></span><span class="ln"><span>yên tâm mỗi ngày.</span></span></h2>
          <p>Từ thăm khám tổng quát đến lựa chọn chuyên khoa, MEDNEX giúp bạn bắt đầu bằng những thông tin rõ ràng và dễ hiểu.</p>
          <div class="hero-actions"><a class="btn" href="${pageContext.request.contextPath}/pages/specialties.jsp" tabindex="-1">Xem chuyên khoa</a><a class="link-line" href="${pageContext.request.contextPath}/pages/stories.jsp" tabindex="-1">Góc sức khỏe</a></div>
        </div>
      </div>
      <div class="hero-nav"><button type="button" id="heroPrev">Trước</button><button type="button" id="heroNext">Sau</button><button type="button" id="heroPause" aria-pressed="false">Tạm dừng</button></div>
    </div>

    <div class="hero-media" aria-hidden="true">
      <div class="hero-scenes" data-speed="0.09">
        <figure class="scene is-active" style="--s:1;--ox:50%;--oy:45%;--op:72% 50%;margin:0"><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt="" fetchpriority="high"></figure>
        <figure class="scene" style="--s:1.5;--ox:50%;--oy:22%;--op:72% 50%;margin:0"><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt=""></figure>
        <figure class="scene" style="--s:1.45;--ox:80%;--oy:30%;--op:100% 50%;margin:0"><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt=""></figure>
      </div>
      <div class="hero-tabs" role="tablist" aria-hidden="false">
        <button type="button" class="hero-tab is-active" role="tab" data-go="0"><span>01</span><strong>Tận tâm</strong><i class="fill"></i></button>
        <button type="button" class="hero-tab" role="tab" data-go="1"><span>02</span><strong>Chủ động</strong><i class="fill"></i></button>
        <button type="button" class="hero-tab" role="tab" data-go="2"><span>03</span><strong>Chuyên khoa</strong><i class="fill"></i></button>
      </div>
    </div>
  </section>

  <!-- GIỚI THIỆU -->
  <section class="section" id="about"><div class="public-container"><div class="intro-grid">
    <span class="overline reveal">01 — Về MEDNEX</span>
    <div>
      <h2 class="display reveal">Chăm sóc sức khỏe<br>không cần <em>phức tạp.</em></h2>
      <div class="intro-bottom reveal" style="--d:.15s"><p>Chúng mình tin rằng trải nghiệm y tế tốt bắt đầu từ sự đơn giản: thông tin dễ tìm, quy trình rõ ràng và một nơi giúp bạn chủ động lên kế hoạch chăm sóc sức khỏe.</p><a class="link-line" href="${pageContext.request.contextPath}/pages/contact.jsp">Tìm hiểu thêm</a></div>
    </div>
  </div></div></section>

  <!-- CHUYÊN KHOA -->
  <section class="section services" id="services"><div class="public-container">
    <div class="section-heading reveal"><div><span class="overline">02 — Chuyên khoa</span><h2 class="display">Chọn điều bạn <em>cần.</em></h2></div><a class="link-line" href="${pageContext.request.contextPath}/pages/specialties.jsp">Tất cả chuyên khoa</a></div>
    <div class="svc-list">
      <a class="svc-row reveal" href="${pageContext.request.contextPath}/pages/specialties.jsp#tong-quat"><span class="no">01</span><h3>Khám tổng quát</h3><p>Chủ động kiểm tra sức khỏe thường xuyên và tầm soát định kỳ.</p><span class="go">Xem thêm</span></a>
      <a class="svc-row reveal" href="${pageContext.request.contextPath}/pages/specialties.jsp#tim-mach"><span class="no">02</span><h3>Tim mạch</h3><p>Quan tâm sức khỏe tim mạch và kiểm tra định kỳ mỗi ngày.</p><span class="go">Xem thêm</span></a>
      <a class="svc-row reveal" href="${pageContext.request.contextPath}/pages/specialties.jsp#nhi-khoa"><span class="no">03</span><h3>Nhi khoa</h3><p>Chăm sóc trẻ nhỏ và đồng hành cùng cả gia đình.</p><span class="go">Xem thêm</span></a>
      <a class="svc-row reveal" href="${pageContext.request.contextPath}/pages/specialties.jsp#co-xuong-khop"><span class="no">04</span><h3>Cơ xương khớp</h3><p>Thăm khám các vấn đề vận động để cơ thể thoải mái hơn.</p><span class="go">Xem thêm</span></a>
    </div>
  </div></section>

  <!-- 3 BƯỚC -->
  <section class="section" id="how-it-works"><div class="public-container"><div class="feature-grid">
    <div class="frame reveal-img"><img data-speed="-0.05" src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt="Đội ngũ bác sĩ MEDNEX" loading="lazy" style="--pos:60% 30%"><div class="frame-tag"><b>MEDNEX</b>Care starts here</div></div>
    <div>
      <span class="overline reveal">03 — Quy trình</span>
      <h2 class="display reveal">Đặt lịch khám.<br><em>Chỉ 3 bước.</em></h2>
      <p class="feature-desc reveal">Từ nhu cầu của bạn đến yêu cầu đặt lịch – mọi thứ được sắp xếp rõ ràng, thuận tiện.</p>
      <div class="steps reveal">
        <div><span>01</span><div><strong>Tìm bác sĩ</strong><p>Chọn chuyên khoa và bác sĩ phù hợp.</p></div></div>
        <div><span>02</span><div><strong>Chọn thời gian</strong><p>Điền thông tin, ngày và buổi khám mong muốn.</p></div></div>
        <div><span>03</span><div><strong>Gửi yêu cầu</strong><p>Theo dõi xác nhận từ cơ sở khám.</p></div></div>
      </div>
      <a class="btn reveal" href="${pageContext.request.contextPath}/booking">Bắt đầu đặt lịch</a>
    </div>
  </div></div></section>

  <!-- GÓC SỨC KHỎE -->
  <section class="section services"><div class="public-container">
    <div class="editorial-header reveal"><span class="overline">04 — Góc sức khỏe</span><h2 class="display">Một chút hiểu biết.<br><em>Thêm nhiều an tâm.</em></h2><p>Những chủ đề gần gũi để hành trình quan tâm sức khỏe mỗi ngày dễ bắt đầu hơn.</p></div>
    <div class="editorial-grid">
      <a href="${pageContext.request.contextPath}/pages/stories.jsp" class="article reveal"><div class="article-art"><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt="" loading="lazy" style="--pos:55% 30%"></div><div class="article-details"><small>Chăm sóc bản thân</small><h3>Bắt đầu từ những thói quen nhỏ.</h3><span class="link-line">Đọc thêm</span></div></a>
      <a href="${pageContext.request.contextPath}/pages/stories.jsp" class="article reveal" style="--d:.15s"><div class="article-art solid"><span>Small steps.<br><em>Big care.</em></span></div><div class="article-details"><small>Sức khỏe gia đình</small><h3>Cùng người thân quan tâm sức khỏe.</h3><span class="link-line">Đọc thêm</span></div></a>
    </div>
  </div></section>

  <!-- CTA -->
  <section class="final-cta"><div class="public-container">
    <span class="overline reveal">MEDNEX — For a better tomorrow</span>
    <h2 class="reveal">Hôm nay chăm sóc.<br><em>Ngày mai an tâm.</em></h2>
    <div class="final-actions reveal"><p>Bạn đã sẵn sàng bắt đầu hành trình chăm sóc sức khỏe theo cách chủ động hơn?</p><a class="btn" href="${pageContext.request.contextPath}/booking">Đặt lịch ngay</a></div>
  </div><div class="final-mark" aria-hidden="true">M</div></section>

</main>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
<%@ include file="/WEB-INF/views/common/chatbox.jspf" %>
<script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/mednex-ui.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/mednex-luxe.js"></script>
</body>
</html>
