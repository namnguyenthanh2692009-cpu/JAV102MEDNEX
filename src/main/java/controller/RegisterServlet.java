package controller;

import dao.AccountDAO;
import util.PasswordUtil;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Locale;
import java.util.regex.Pattern;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private final AccountDAO accounts = new AccountDAO();
    private static final Pattern EMAIL = Pattern.compile("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$");
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String name = safe(req.getParameter("fullname"));
        String email = safe(req.getParameter("email")).toLowerCase(Locale.ROOT);
        String password = req.getParameter("password");
        String confirm = req.getParameter("confirmPassword");
        String error = null;
        if (name.length() < 2 || name.length() > 100) error = "Họ tên phải dài từ 2 đến 100 ký tự.";
        else if (email.length() > 150 || !EMAIL.matcher(email).matches()) error = "Email không đúng định dạng.";
        else if (password == null || password.length() < 8 || password.length() > 128) error = "Mật khẩu cần từ 8 đến 128 ký tự.";
        else if (!password.equals(confirm)) error = "Mật khẩu xác nhận không khớp.";
        if (error == null) {
            try { accounts.registerPatient(name, email, PasswordUtil.hash(password));
                  req.getSession().setAttribute("authSuccess", "Đăng ký thành công! Hãy đăng nhập.");
                  resp.sendRedirect(req.getContextPath() + "/login.jsp"); return;
            } catch (SQLException e) {
                error = (e.getErrorCode() == 2601 || e.getErrorCode() == 2627)
                        ? "Email đã được sử dụng. Vui lòng chọn email khác." : "Không kết nối được SQL Server hoặc thiếu bảng dữ liệu. Kiểm tra hướng dẫn cấu hình.";
                getServletContext().log("Lỗi đăng ký", e);
            }
        }
        req.setAttribute("authError", error); req.setAttribute("inputName", name); req.setAttribute("inputEmail", email);
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }
    private static String safe(String s) { return s == null ? "" : s.trim(); }
}
