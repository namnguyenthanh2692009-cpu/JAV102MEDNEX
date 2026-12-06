<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,dao.AppointmentDAO,util.Html" %>
<!DOCTYPE html><html lang="vi"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>MEDNEX | Quản lý lịch khám</title>
<link rel="preload" href="${pageContext.request.contextPath}/assets/fonts/cormorant-garamond-latin-500-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/mednex-luxe.css">
<script>document.documentElement.className+=' js'</script>
</head><body class="vip-app"><%@ include file="sidebar.jspf" %><main class="vip-main">
<%@ include file="topbar.jspf" %><div class="vip-content"><div class="vip-page-head"><div><span class="vip-eyebrow">APPOINTMENTS</span>
<h1>Quản lý lịch khám</h1><p>Xem lịch được lưu bằng JDBC và xác nhận hoặc hủy yêu cầu.</p></div></div>
<% String flash=(String)session.getAttribute("appointmentFlash");if(flash!=null){session.removeAttribute("appointmentFlash");%>
<div class="mn-form-alert mn-success"><%= Html.escape(flash) %></div><%}%>
<% if(request.getAttribute("loadError")!=null){ %><div class="mn-form-alert mn-error"><%=Html.escape(request.getAttribute("loadError"))%></div><%}%>
<div class="mn-admin-table-wrap"><table class="mn-admin-table"><thead><tr><th>Mã lịch</th><th>Bệnh nhân</th><th>Liên hệ</th><th>Bác sĩ / chuyên khoa</th><th>Ngày - giờ dự kiến</th><th>Trạng thái</th><th>Thao tác</th></tr></thead><tbody>
<% List<AppointmentDAO.Booking> bookings=(List<AppointmentDAO.Booking>)request.getAttribute("bookings");
if(bookings!=null) for(AppointmentDAO.Booking b:bookings){%>
<tr><td>#<%=b.getId()%></td><td><%=Html.escape(b.getPatient())%></td><td><%=Html.escape(b.getPhone())%></td>
<td><%=Html.escape(b.getDoctor())%><small><%=Html.escape(b.getSpecialty())%></small></td>
<td><%=Html.escape(b.getDate())%><small><%=Html.escape(b.getTime())%></small></td>
<td><span class="mn-status"><%=Html.escape(b.getStatus())%></span></td>
<td><form method="post" action="${pageContext.request.contextPath}/admin/appointments" class="mn-inline-form">
<input type="hidden" name="id" value="<%=b.getId()%>"><select name="status" aria-label="Trạng thái lịch #<%=b.getId()%>">
<option value="Chờ xác nhận" <%= "Chờ xác nhận".equals(b.getStatus())?"selected":"" %>>Chờ xác nhận</option>
<option value="Đã xác nhận" <%= "Đã xác nhận".equals(b.getStatus())?"selected":"" %>>Đã xác nhận</option>
<option value="Hoàn thành" <%= "Hoàn thành".equals(b.getStatus())?"selected":"" %>>Hoàn thành</option>
<option value="Đã hủy" <%= "Đã hủy".equals(b.getStatus())?"selected":"" %>>Đã hủy</option>
</select><button type="submit">Lưu</button></form></td></tr><%}%>
<%if(bookings==null||bookings.isEmpty()){%><tr><td colspan="7">Chưa có yêu cầu đặt lịch nào.</td></tr><%}%>
</tbody></table></div></div></main></body></html>
