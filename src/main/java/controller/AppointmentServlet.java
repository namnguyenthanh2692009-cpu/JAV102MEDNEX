package controller;

import dao.AppointmentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeParseException;
import java.util.regex.Pattern;

@WebServlet("/booking")
public class AppointmentServlet extends HttpServlet {
    private final AppointmentDAO dao = new AppointmentDAO();
    private static final Pattern PHONE = Pattern.compile("^[0-9+() .-]{9,16}$");
    private static final Pattern EMAIL = Pattern.compile("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$");

    @Override protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { render(request, response); }

    @Override protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String fullName = trim(request.getParameter("fullname"));
        String phone = trim(request.getParameter("phone"));
        String email = trim(request.getParameter("email"));
        String reason = trim(request.getParameter("reason"));
        try {
            if (fullName.length() < 2 || fullName.length() > 100) throw new IllegalArgumentException("Họ tên cần từ 2–100 ký tự.");
            if (!PHONE.matcher(phone).matches()) throw new IllegalArgumentException("Số điện thoại không hợp lệ.");
            if (email.length() > 150 || (!email.isBlank() && !EMAIL.matcher(email).matches()))
                throw new IllegalArgumentException("Email không hợp lệ.");
            if (reason.length() > 500) throw new IllegalArgumentException("Lý do khám không vượt quá 500 ký tự.");
            LocalDate birth = trim(request.getParameter("birth")).isBlank() ? null : LocalDate.parse(request.getParameter("birth"));
            if (birth != null && birth.isAfter(LocalDate.now())) throw new IllegalArgumentException("Ngày sinh không hợp lệ.");
            LocalDate date = LocalDate.parse(trim(request.getParameter("date")));
            if (date.isBefore(LocalDate.now())) throw new IllegalArgumentException("Ngày khám phải từ hôm nay trở đi.");
            String session = trim(request.getParameter("session"));
            LocalTime time;
            if ("MORNING".equals(session)) time = LocalTime.of(8, 0);
            else if ("AFTERNOON".equals(session)) time = LocalTime.of(13, 30);
            else throw new IllegalArgumentException("Vui lòng chọn buổi khám.");
            int doctorId = Integer.parseInt(trim(request.getParameter("doctorId")));
            if (doctorId < 1) throw new IllegalArgumentException("Vui lòng chọn bác sĩ.");
            if (!"on".equals(request.getParameter("consent"))) throw new IllegalArgumentException("Bạn cần đồng ý gửi thông tin đặt lịch.");
            int id = dao.create(fullName, phone, email, birth, doctorId, date, time, reason);
            request.setAttribute("bookingSuccess", "Đã lưu yêu cầu đặt lịch #" + id + " thành công. Trạng thái: Chờ xác nhận. Khung giờ là buổi khám dự kiến, chưa phải lịch được xác nhận.");
        } catch (IllegalArgumentException e) {
            request.setAttribute("bookingError", "Thông tin chưa hợp lệ: " + e.getMessage());
        } catch (SQLException e) {
            getServletContext().log("Không lưu được lịch khám", e);
            request.setAttribute("bookingError", "Không lưu được lịch khám. Kiểm tra cấu hình SQL Server và dữ liệu bác sĩ.");
        }
        render(request, response);
    }

    private void render(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try { req.setAttribute("doctorList", dao.getActiveDoctors()); }
        catch (SQLException e) {
            getServletContext().log("Không tải được bác sĩ", e);
            req.setAttribute("bookingError", "Chưa kết nối được SQL Server để tải danh sách bác sĩ.");
        }
        req.getRequestDispatcher("/WEB-INF/views/booking.jsp").forward(req, resp);
    }

    private String trim(String s) { return s == null ? "" : s.trim(); }
}
