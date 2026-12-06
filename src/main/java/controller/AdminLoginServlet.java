
package controller;

import dao.AccountDAO;
import model.Account;
import util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Locale;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {

    private final AccountDAO accounts = new AccountDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || password == null
                || email.trim().isEmpty() || password.isEmpty()) {

            req.setAttribute("error", "Vui lòng nhập đầy đủ thông tin.");
            req.getRequestDispatcher("/admin-login.jsp").forward(req, resp);
            return;
        }

        email = email.trim().toLowerCase(Locale.ROOT);

        try {
            Account admin = accounts.findAdminByEmail(email);
            if (admin == null
                    || !PasswordUtil.verify(password, admin.getPasswordHash())) {

                req.setAttribute("error", "Email hoặc mật khẩu không đúng.");
                req.getRequestDispatcher("/admin-login.jsp").forward(req, resp);
                return;
            }

            // Tạo session mới sau khi xác thực thành công.
            HttpSession session = req.getSession(true);
            req.changeSessionId();

            session.setAttribute("admin", admin);
            session.setAttribute("accountId", admin.getId());
            session.setAttribute("accountName", admin.getFullName());
            session.setAttribute("accountRole", admin.getRole());
            session.setMaxInactiveInterval(30 * 60);

            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");

        } catch (Exception e) {
            getServletContext().log("Lỗi đăng nhập Admin", e);
            throw new ServletException("Không thể đăng nhập Admin.", e);
        }
    }
}
