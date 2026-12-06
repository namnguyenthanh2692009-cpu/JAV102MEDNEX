package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/demo-action")
public class DemoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        String message = "Đã nhận thao tác: " + (action == null ? "demo" : action)
                + ". Đây là bản trình diễn giao diện, dữ liệu chưa được lưu vào cơ sở dữ liệu.";
        request.getSession().setAttribute("demoMessage", message);

        String page = request.getParameter("page");
        if ("login".equals(page)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        } else if ("register".equals(page)) {
            response.sendRedirect(request.getContextPath() + "/register.jsp");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
        }
    }
}
