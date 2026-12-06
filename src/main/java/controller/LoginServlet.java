
package controller;

import dao.AccountDAO;
import model.Account;
import util.PasswordUtil;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Locale;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final AccountDAO dao = new AccountDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String email = req.getParameter("email") == null
                ? ""
                : req.getParameter("email").trim().toLowerCase(Locale.ROOT);

        String password = req.getParameter("password");
        String error = "Email hoặc mật khẩu không chính xác.";

        if (email.length() <= 150 && password != null && password.length() <= 128) {
            try {
                Account account = dao.findByEmail(email);

                // Tài khoản ADMIN phải đăng nhập ở trang quản trị riêng.
                if (account != null
                        && !"ADMIN".equals(account.getRole())
                        && PasswordUtil.verify(password, account.getPasswordHash())) {

                    HttpSession session = req.getSession(true);
                    req.changeSessionId();

                    session.setAttribute("accountId", account.getId());
                    session.setAttribute("accountName", account.getFullName());
                    session.setAttribute("accountRole", account.getRole());
                    session.setMaxInactiveInterval(30 * 60);

                    resp.sendRedirect(req.getContextPath() + "/");
                    return;
                }

            } catch (SQLException e) {
                error = "Không kết nối được SQL Server hoặc chưa tạo bảng TaiKhoan.";
                getServletContext().log("Lỗi đăng nhập", e);
            }
        }

        req.setAttribute("authError", error);
        req.setAttribute("inputEmail", email);
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }
}
