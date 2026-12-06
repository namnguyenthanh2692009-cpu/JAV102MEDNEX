package controller;

import dao.AppointmentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/appointments")
public class AppointmentAdminServlet extends HttpServlet {
    private final AppointmentDAO dao=new AppointmentDAO();
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException,IOException {
        try { req.setAttribute("bookings",dao.findBookings()); }
        catch(SQLException e) {
            getServletContext().log("Lỗi tải lịch khám",e);
            req.setAttribute("loadError","Không tải được lịch khám. Kiểm tra kết nối SQL Server.");
        }
        req.getRequestDispatcher("/WEB-INF/views/admin/appointments.jsp").forward(req,resp);
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException,IOException {
        req.setCharacterEncoding("UTF-8");
        try {
            int id=Integer.parseInt(req.getParameter("id"));
            String status=req.getParameter("status");
            boolean updated=dao.updateStatus(id,status);
            req.getSession().setAttribute("appointmentFlash",updated ? "Đã cập nhật trạng thái lịch #"+id : "Không tìm thấy lịch khám.");
        } catch (SQLException | IllegalArgumentException e) {
            getServletContext().log("Lỗi cập nhật lịch khám",e);
            req.getSession().setAttribute("appointmentFlash","Không thể cập nhật trạng thái. Kiểm tra dữ liệu và kết nối SQL Server.");
        }
        resp.sendRedirect(req.getContextPath()+"/admin/appointments");
    }
}
