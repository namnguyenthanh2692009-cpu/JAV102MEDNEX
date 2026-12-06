package controller;

import dao.MedicineDAO;
import model.Medicine;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDate;

@WebServlet("/admin/medicines")
public class MedicineServlet extends HttpServlet {
    private final MedicineDAO dao=new MedicineDAO();
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
        req.setAttribute("medicines",dao.findAll());
        req.setAttribute("dbConfigured",util.Database.isConfigured());
        req.getRequestDispatcher("/admin/medicines.jsp").forward(req,resp);
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
        req.setCharacterEncoding("UTF-8");String action=req.getParameter("action");
        try{
            if("delete".equals(action)){dao.delete(Integer.parseInt(req.getParameter("id")));req.getSession().setAttribute("flash","Đã xóa thuốc.");}
            else{
                Medicine m=new Medicine();String id=req.getParameter("id");
                if(id!=null&&!id.isBlank())m.setId(Integer.parseInt(id));
                m.setCode(req.getParameter("code"));m.setName(req.getParameter("name"));m.setCategory(req.getParameter("category"));
                m.setManufacturer(req.getParameter("manufacturer"));m.setUnit(req.getParameter("unit"));
                m.setQuantity(Integer.parseInt(req.getParameter("quantity")));m.setMinStock(Integer.parseInt(req.getParameter("minStock")));
                m.setPurchasePrice(new BigDecimal(req.getParameter("purchasePrice")));m.setSalePrice(new BigDecimal(req.getParameter("salePrice")));
                m.setExpiryDate(LocalDate.parse(req.getParameter("expiryDate")));m.setStatus("ACTIVE");
                dao.save(m);req.getSession().setAttribute("flash","Đã lưu thông tin thuốc thành công.");
            }
        }catch(Exception e){req.getSession().setAttribute("flash","Không thể thực hiện: "+e.getMessage());}
        resp.sendRedirect(req.getContextPath()+"/admin/medicines");
    }
}
