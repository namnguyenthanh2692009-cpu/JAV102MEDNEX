package dao;

import model.Medicine;
import util.Database;
import java.sql.*;
import java.util.*;
import java.math.BigDecimal;
import java.time.LocalDate;

public class MedicineDAO {
    private static final List<Medicine> DEMO = new ArrayList<>();
    private static int nextId=8;
    static {
        String[][] rows={
          {"MED001","Paracetamol 500mg","Giảm đau - hạ sốt","DHG Pharma","Hộp","240","30","12000","25000","2027-08-18"},
          {"MED002","Amoxicillin 500mg","Kháng sinh","Imexpharm","Hộp","18","25","55000","85000","2027-03-12"},
          {"MED003","Vitamin C 1000mg","Vitamin","DHG Pharma","Tuýp","156","20","26000","42000","2027-11-20"},
          {"MED004","Oresol","Bù điện giải","Bidiphar","Hộp","8","20","9000","18000","2027-01-15"},
          {"MED005","Loratadin 10mg","Chống dị ứng","Pymepharco","Hộp","92","20","18000","32000","2027-09-04"},
          {"MED006","Cefixim 200mg","Kháng sinh","Traphaco","Hộp","64","15","68000","96000","2026-12-28"},
          {"MED007","Natri Clorid 0,9%","Dung dịch","Pharmedic","Chai","195","30","7000","12000","2027-10-10"}
        };
        for(int i=0;i<rows.length;i++) {
            String[] r=rows[i];
            DEMO.add(new Medicine(i+1,r[0],r[1],r[2],r[3],r[4],Integer.parseInt(r[5]),Integer.parseInt(r[6]),
                new BigDecimal(r[7]),new BigDecimal(r[8]),LocalDate.parse(r[9]),"ACTIVE"));
        }
    }
    private Medicine map(ResultSet rs)throws SQLException {
        java.sql.Date d=rs.getDate("expiry_date");
        return new Medicine(rs.getInt("id"),rs.getString("code"),rs.getString("name"),rs.getString("category"),
          rs.getString("manufacturer"),rs.getString("unit"),rs.getInt("quantity"),rs.getInt("min_stock"),
          rs.getBigDecimal("purchase_price"),rs.getBigDecimal("sale_price"),d==null?null:d.toLocalDate(),rs.getString("status"));
    }
    public List<Medicine> findAll() {
        if(!Database.isConfigured()) return new ArrayList<>(DEMO);
        List<Medicine> list=new ArrayList<>();
        String sql="SELECT * FROM Medicines ORDER BY name";
        try(Connection c=Database.getConnection();PreparedStatement p=c.prepareStatement(sql);ResultSet r=p.executeQuery()){
            while(r.next())list.add(map(r));
        }catch(Exception e){throw new RuntimeException("Không đọc được Medicines: "+e.getMessage(),e);}
        return list;
    }
    public void save(Medicine m) {
        if(!Database.isConfigured()){
            if(m.getId()>0){for(int i=0;i<DEMO.size();i++)if(DEMO.get(i).getId()==m.getId()){DEMO.set(i,m);return;}}
            m.setId(nextId++); DEMO.add(m); return;
        }
        String sql=m.getId()>0?
          "UPDATE Medicines SET code=?,name=?,category=?,manufacturer=?,unit=?,quantity=?,min_stock=?,purchase_price=?,sale_price=?,expiry_date=?,status=? WHERE id=?":
          "INSERT INTO Medicines(code,name,category,manufacturer,unit,quantity,min_stock,purchase_price,sale_price,expiry_date,status) VALUES(?,?,?,?,?,?,?,?,?,?,?)";
        try(Connection c=Database.getConnection();PreparedStatement p=c.prepareStatement(sql)){
            int i=1;p.setString(i++,m.getCode());p.setString(i++,m.getName());p.setString(i++,m.getCategory());p.setString(i++,m.getManufacturer());
            p.setString(i++,m.getUnit());p.setInt(i++,m.getQuantity());p.setInt(i++,m.getMinStock());p.setBigDecimal(i++,m.getPurchasePrice());
            p.setBigDecimal(i++,m.getSalePrice());p.setDate(i++,m.getExpiryDate()==null?null:java.sql.Date.valueOf(m.getExpiryDate()));p.setString(i++,m.getStatus());
            if(m.getId()>0)p.setInt(i,m.getId());p.executeUpdate();
        }catch(Exception e){throw new RuntimeException("Không lưu được thuốc: "+e.getMessage(),e);}
    }
    public void delete(int id){
        if(!Database.isConfigured()){DEMO.removeIf(m->m.getId()==id);return;}
        try(Connection c=Database.getConnection();PreparedStatement p=c.prepareStatement("DELETE FROM Medicines WHERE id=?")){
            p.setInt(1,id);p.executeUpdate();
        }catch(Exception e){throw new RuntimeException("Không xóa được thuốc: "+e.getMessage(),e);}
    }
    public Medicine find(int id){return findAll().stream().filter(m->m.getId()==id).findFirst().orElse(null);}
    public void sell(int id,int qty){
        if(qty<1)throw new IllegalArgumentException("Số lượng bán phải lớn hơn 0.");
        if(!Database.isConfigured()){
            Medicine m=find(id);if(m==null)throw new IllegalArgumentException("Không tìm thấy thuốc.");
            if(m.getQuantity()<qty)throw new IllegalArgumentException("Tồn kho không đủ.");
            m.setQuantity(m.getQuantity()-qty);return;
        }
        try(Connection c=Database.getConnection()){
            c.setAutoCommit(false);
            BigDecimal unitPrice;
            try(PreparedStatement q=c.prepareStatement("SELECT sale_price FROM Medicines WHERE id=?")) {
                q.setInt(1,id); try(ResultSet r=q.executeQuery()){if(!r.next())throw new IllegalArgumentException("Không tìm thấy thuốc.");unitPrice=r.getBigDecimal(1);}
            }
            try(PreparedStatement p=c.prepareStatement("UPDATE Medicines SET quantity=quantity-? WHERE id=? AND quantity>=?")){
                p.setInt(1,qty);p.setInt(2,id);p.setInt(3,qty);
                if(p.executeUpdate()==0)throw new IllegalArgumentException("Không đủ tồn kho.");
            }
            try(PreparedStatement s=c.prepareStatement("INSERT INTO Sales(medicine_id,quantity,unit_price,total_amount,sold_at) VALUES(?,?,?,?,GETDATE())")){
                s.setInt(1,id);s.setInt(2,qty);s.setBigDecimal(3,unitPrice);s.setBigDecimal(4,unitPrice.multiply(BigDecimal.valueOf(qty)));s.executeUpdate();
            }
            c.commit();
        }catch(Exception e){throw new RuntimeException("Không hoàn tất bán thuốc: "+e.getMessage(),e);}
    }
    public int count(){return findAll().size();}
    public int lowStock(){return (int)findAll().stream().filter(m->m.getQuantity()<=m.getMinStock()).count();}
    public int expiring(){LocalDate limit=LocalDate.now().plusDays(90);return (int)findAll().stream().filter(m->m.getExpiryDate()!=null&&!m.getExpiryDate().isAfter(limit)).count();}
    public BigDecimal inventoryValue(){return findAll().stream().map(m->m.getSalePrice().multiply(BigDecimal.valueOf(m.getQuantity()))).reduce(BigDecimal.ZERO,BigDecimal::add);}
}
