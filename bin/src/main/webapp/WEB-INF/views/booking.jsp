<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html lang="vi"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Đặt lịch khám | MEDNEX</title>
<link rel="preload" href="${pageContext.request.contextPath}/assets/fonts/cormorant-garamond-latin-500-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/mednex-luxe.css">
<script>document.documentElement.className+=' js'</script>
</head>
<body class="mednex-public mn-inner-page"><%@ include file="/WEB-INF/views/common/header.jspf" %>
<main><section class="mn-page-banner"><div class="public-container mn-page-banner-inner"><div><span class="mn-breadcrumb"><a href="${pageContext.request.contextPath}/">Trang chủ</a> / Đặt lịch khám</span><div class="public-eyebrow"><i></i> MEDNEX HEALTHCARE</div><h1>Đặt lịch khám</h1><p>Đặt lịch thuận tiện, chủ động thời gian</p></div><img src="${pageContext.request.contextPath}/assets/images/mednex-doctors.png" alt="Đội ngũ y tế MEDNEX"></div></section>
<section class="booking-section" id="booking">
 <div class="public-container booking-layout">
  <div class="booking-intro reveal"><div class="public-eyebrow"><i></i> BOOK AN APPOINTMENT</div><h2>Đặt hẹn khám<br><em>nhanh chóng</em></h2><p>Để lại thông tin, Yêu cầu được lưu vào hệ thống để chờ xác nhận. Vui lòng chọn bác sĩ đang hoạt động.</p>
   <div class="booking-steps"><div><span>01</span><p><b>Điền thông tin</b><small>Thông tin liên hệ cơ bản</small></p></div><div><span>02</span><p><b>Chọn lịch khám</b><small>Chuyên khoa, ngày và buổi khám</small></p></div><div><span>03</span><p><b>Xác nhận yêu cầu</b><small>Lưu yêu cầu và nhận mã lịch khám</small></p></div></div>
   <div class="booking-help">Cần hỗ trợ đặt lịch? <b>Đội ngũ MEDNEX luôn sẵn sàng lắng nghe.</b></div>
  </div>
  <form class="appointment-card reveal" id="appointmentForm" action="${pageContext.request.contextPath}/booking" method="post">
   <% if (request.getAttribute("bookingError") != null) { %><div class="mn-form-alert mn-error" role="alert"><%= util.Html.escape(request.getAttribute("bookingError")) %></div><% } %>
   <% if (request.getAttribute("bookingSuccess") != null) { %><div class="mn-form-alert mn-success" role="status"><%= util.Html.escape(request.getAttribute("bookingSuccess")) %></div><% } %>
   <div class="form-heading"><div><span>MEDNEX APPOINTMENT</span><h3>Thông tin đặt lịch</h3></div></div>
   <div class="form-grid">
    <label>Họ và tên <b>*</b><input name="fullname" placeholder="Nguyễn Văn A" required></label>
    <label>Số điện thoại <b>*</b><input name="phone" type="tel" pattern="[0-9+() .-]{9,16}" placeholder="09xx xxx xxx" required></label>
    <label>Email <small>(không bắt buộc)</small><input name="email" type="email" placeholder="email@example.com"></label>
    <label>Ngày sinh<input name="birth" type="date"></label>
    <label class="full-field">Bác sĩ và chuyên khoa <b>*</b><select name="doctorId" required>
      <option value="">Chọn bác sĩ theo chuyên khoa</option>
      <% java.util.List<dao.AppointmentDAO.Doctor> doctors = (java.util.List<dao.AppointmentDAO.Doctor>) request.getAttribute("doctorList");
         if (doctors != null) for (dao.AppointmentDAO.Doctor doctor : doctors) { %>
        <option value="<%= doctor.getId() %>"><%= util.Html.escape(doctor.getSpecialty()) %> — <%= util.Html.escape(doctor.getName()) %></option>
      <% } %>
    </select><small>Danh sách được lấy trực tiếp từ cơ sở dữ liệu.</small></label>
    <label>Ngày khám <b>*</b><input name="date" type="date" required></label>
    <label>Buổi khám <b>*</b><select name="session" required><option value="">Chọn buổi khám</option><option value="MORNING">Buổi sáng (dự kiến từ 08:00)</option><option value="AFTERNOON">Buổi chiều (dự kiến từ 13:30)</option></select></label>
    <label class="full-field">Lý do khám / Ghi chú<textarea name="reason" rows="3" placeholder="Mô tả ngắn nhu cầu khám của bạn..."></textarea></label>
   </div>
   <label class="consent"><input type="checkbox" name="consent" required> Tôi đồng ý gửi thông tin cá nhân để MEDNEX xử lý yêu cầu đặt lịch.</label>
   <button class="submit-booking" type="submit">Gửi yêu cầu đặt lịch </button>
   <small class="form-disclaimer">* Lịch khám chỉ có hiệu lực sau khi được cơ sở khám xác nhận. Không dùng biểu mẫu này cho trường hợp khẩn cấp.</small>
   <div class="booking-success" id="bookingSuccess" role="status" aria-live="polite"></div>
  </form>
 </div>
</section>
</main><%@ include file="/WEB-INF/views/common/footer.jspf" %><%@ include file="/WEB-INF/views/common/chatbox.jspf" %><script src="${pageContext.request.contextPath}/assets/js/app.js"></script><script src="${pageContext.request.contextPath}/assets/js/mednex-ui.js"></script><script src="${pageContext.request.contextPath}/assets/js/mednex-luxe.js"></script></body></html>