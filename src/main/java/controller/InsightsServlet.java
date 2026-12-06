package controller;

import dao.MedicineDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.util.*;

@WebServlet(urlPatterns={"/alerts","/reports"})
public class InsightsServlet extends HttpServlet {
    private final MedicineDAO dao=new MedicineDAO();
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
        List<model.Medicine> all=dao.findAll();req.setAttribute("medicines",all);
        req.setAttribute("lowStock",all.stream().filter(m->m.getQuantity()<=m.getMinStock()).toList());
        req.setAttribute("expiring",all.stream().filter(m->m.getExpiryDate()!=null&&!m.getExpiryDate().isAfter(LocalDate.now().plusDays(90))).toList());
        req.setAttribute("totalValue",dao.inventoryValue());req.setAttribute("dbConfigured",util.Database.isConfigured());
        if(req.getServletPath().equals("/alerts"))req.getRequestDispatcher("/admin/alerts.jsp").forward(req,resp);
        else req.getRequestDispatcher("/admin/reports.jsp").forward(req,resp);
    }
}
