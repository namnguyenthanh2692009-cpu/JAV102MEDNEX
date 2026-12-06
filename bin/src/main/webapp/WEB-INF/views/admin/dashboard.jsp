<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*,model.Medicine,java.math.BigDecimal" %>
<%
List<Medicine> medicines=(List<Medicine>)request.getAttribute("medicines");
if(medicines==null) medicines=new dao.MedicineDAO().findAll();
int total=medicines.size(),low=0,exp=0; BigDecimal value=BigDecimal.ZERO;
for(Medicine m:medicines){if(m.getQuantity()<=m.getMinStock())low++;if(m.getExpiryDate()!=null&&!m.getExpiryDate().isAfter(java.time.LocalDate.now().plusDays(90)))exp++;value=value.add(m.getSalePrice().multiply(BigDecimal.valueOf(m.getQuantity())));}
String flash=(String)session.getAttribute("flash"); if(flash!=null)session.removeAttribute("flash");
%>
<!DOCTYPE html><html lang="vi"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>MEDNEX | Dashboard</title>
<link rel="preload" href="${pageContext.request.contextPath}/assets/fonts/cormorant-garamond-latin-500-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/mednex-luxe.css">
<script>document.documentElement.className+=' js'</script>
</head><body class="vip-app">
<%@ include file="sidebar.jspf" %><main class="vip-main"><%@ include file="topbar.jspf" %><div class="vip-content">
<div class="vip-page-head"><div><span class="vip-eyebrow">OVERVIEW / CONTROL CENTER</span><h1>Tổng quan hoạt động</h1><p>Chào mừng trở lại. Đây là tình hình kho thuốc của MEDNEX hôm nay.</p></div><a class="vip-btn vip-primary" href="${pageContext.request.contextPath}/admin/medicines">Quản lý thuốc</a></div>
<%if(flash!=null){%><div class="vip-flash"><%=flash%></div><%}%>
<div class="vip-kpis">
<div class="vip-kpi"><label>TỔNG MẶT HÀNG</label><strong><%=total%></strong><small>Thuốc đang quản lý</small></div>
<div class="vip-kpi"><label>SẮP HẾT TỒN KHO</label><strong><%=low%></strong><small>Cần lên kế hoạch nhập</small></div>
<div class="vip-kpi"><label>SẮP HẾT HẠN</label><strong><%=exp%></strong><small>Trong vòng 90 ngày</small></div>
<div class="vip-kpi featured"><label>GIÁ TRỊ TỒN KHO</label><strong><%=String.format("%,.0f",value)%> ₫</strong><small>Tạm tính theo giá bán</small></div>
</div>
<div class="vip-grid-two">
<section class="vip-card"><div class="vip-card-head"><div><h2>Phân tích tồn kho</h2><p>Tình trạng số lượng thuốc hiện tại</p></div><span class="vip-live">LIVE DATA</span></div>
<div class="stock-chart"><div class="chart-donut" style="--good:<%=Math.max(0,total-low-exp)*100/Math.max(1,total)%>%;"><div><b><%=total%></b><small>MẶT HÀNG</small></div></div><div class="chart-legend"><span><i class="dot teal"></i> Đủ hàng <b><%=Math.max(0,total-low)%></b></span><span><i class="dot amber"></i> Tồn thấp <b><%=low%></b></span><span><i class="dot rose"></i> Cần kiểm tra hạn <b><%=exp%></b></span></div></div></section>
<section class="vip-card"><div class="vip-card-head"><div><h2>Truy cập nhanh</h2><p>Các nghiệp vụ thường dùng</p></div></div><div class="quick-grid"><a href="${pageContext.request.contextPath}/admin/medicines"><b>Quản lý thuốc</b><small>Thêm, sửa, xóa, tìm kiếm</small></a><a href="${pageContext.request.contextPath}/pos"><b>Bán thuốc POS</b><small>Tạo giao dịch bán hàng</small></a><a href="${pageContext.request.contextPath}/alerts"><b>Cảnh báo kho</b><small>Thuốc sắp hết, sắp hết hạn</small></a><a href="${pageContext.request.contextPath}/reports"><b>Báo cáo</b><small>Giá trị và hiệu suất kho</small></a></div></section>
</div>
<section class="vip-card"><div class="vip-card-head"><div><h2>Thuốc cần chú ý</h2><p>Các mặt hàng tồn kho thấp hoặc gần hết hạn</p></div><a class="vip-text-link" href="${pageContext.request.contextPath}/alerts">Xem tất cả</a></div><div class="vip-table-wrap"><table class="vip-table"><thead><tr><th>MÃ THUỐC</th><th>TÊN THUỐC</th><th>DANH MỤC</th><th>TỒN KHO</th><th>HẠN SỬ DỤNG</th><th>TRẠNG THÁI</th></tr></thead><tbody>
<%int shown=0;for(Medicine m:medicines){boolean isLow=m.getQuantity()<=m.getMinStock();boolean isExp=m.getExpiryDate()!=null&&!m.getExpiryDate().isAfter(java.time.LocalDate.now().plusDays(90));if(isLow||isExp){shown++;%><tr><td><span class="code-chip"><%=m.getCode()%></span></td><td><b><%=m.getName()%></b><small><%=m.getManufacturer()%></small></td><td><%=m.getCategory()%></td><td><span class="vip-status <%=isLow?"danger":"success"%>"><%=m.getQuantity()%> <%=m.getUnit()%></span></td><td><%=m.getExpiryDate()%></td><td><span class="vip-status <%=isLow?"warning":"info"%>"><%=isLow?"Tồn thấp": "Gần hết hạn"%></span></td></tr><%if(shown==5)break;}}if(shown==0){%><tr><td colspan="6" class="empty-state">Kho đang ổn định. Chưa có thuốc cần cảnh báo.</td></tr><%}%>
</tbody></table></div></section>
<div class="vip-footer">MEDNEX · PREMIUM HEALTHCARE MANAGEMENT <span>Java Web · JSP / Servlet</span></div></div></main><script src="${pageContext.request.contextPath}/assets/js/vip.js"></script></body></html>
