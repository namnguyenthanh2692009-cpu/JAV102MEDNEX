package controller;

import dao.MedicineDAO;
import model.Medicine;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.*;

@WebServlet("/pos")
public class PosServlet extends HttpServlet {
    private final MedicineDAO dao=new MedicineDAO();
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
        req.setAttribute("medicines",dao.findAll());req.getRequestDispatcher("/admin/pos.jsp").forward(req,resp);
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
        req.setCharacterEncoding("UTF-8");
        try{
            int id=Integer.parseInt(req.getParameter("medicineId")),qty=Integer.parseInt(req.getParameter("quantity"));
            Medicine m=dao.find(id);if(m==null)throw new IllegalArgumentException("Không tìm thấy thuốc.");
            dao.sell(id,qty);
            @SuppressWarnings("unchecked") List<Map<String,Object>> sales=(List<Map<String,Object>>)req.getSession().getAttribute("sales");
            if(sales==null){sales=new ArrayList<>();req.getSession().setAttribute("sales",sales);}
            Map<String,Object> sale=new LinkedHashMap<>();sale.put("name",m.getName());sale.put("qty",qty);
            sale.put("total",m.getSalePrice().multiply(BigDecimal.valueOf(qty)));sale.put("time",new Date());sales.add(0,sale);
            req.getSession().setAttribute("flash","Bán hàng thành công. Đã trừ "+qty+" sản phẩm khỏi tồn kho.");
        }catch(Exception e){req.getSession().setAttribute("flash","Giao dịch chưa hoàn tất: "+e.getMessage());}
        resp.sendRedirect(req.getContextPath()+"/pos");
    }
}
