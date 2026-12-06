
package controller;

import dao.MedicineDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class DashboardServlet extends HttpServlet {

    private final MedicineDAO dao = new MedicineDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null ||
            !"ADMIN".equals(session.getAttribute("accountRole"))) {
            resp.sendRedirect(req.getContextPath() + "/admin-login.jsp");
            return;
        }

        req.setAttribute("medicines", dao.findAll());

        req.getRequestDispatcher("/admin/dashboard.jsp")
           .forward(req, resp);
    }
}
