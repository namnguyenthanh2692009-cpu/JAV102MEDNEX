package model;

import java.math.BigDecimal;
import java.time.LocalDate;

public class Medicine {
    private int id, quantity, minStock;
    private String code, name, category, manufacturer, unit, status;
    private BigDecimal purchasePrice, salePrice;
    private LocalDate expiryDate;

    public Medicine() {}
    public Medicine(int id, String code, String name, String category, String manufacturer,
                    String unit, int quantity, int minStock, BigDecimal purchasePrice,
                    BigDecimal salePrice, LocalDate expiryDate, String status) {
        this.id=id; this.code=code; this.name=name; this.category=category; this.manufacturer=manufacturer;
        this.unit=unit; this.quantity=quantity; this.minStock=minStock; this.purchasePrice=purchasePrice;
        this.salePrice=salePrice; this.expiryDate=expiryDate; this.status=status;
    }
    public int getId(){return id;} public void setId(int v){id=v;}
    public String getCode(){return code;} public void setCode(String v){code=v;}
    public String getName(){return name;} public void setName(String v){name=v;}
    public String getCategory(){return category;} public void setCategory(String v){category=v;}
    public String getManufacturer(){return manufacturer;} public void setManufacturer(String v){manufacturer=v;}
    public String getUnit(){return unit;} public void setUnit(String v){unit=v;}
    public int getQuantity(){return quantity;} public void setQuantity(int v){quantity=v;}
    public int getMinStock(){return minStock;} public void setMinStock(int v){minStock=v;}
    public BigDecimal getPurchasePrice(){return purchasePrice;} public void setPurchasePrice(BigDecimal v){purchasePrice=v;}
    public BigDecimal getSalePrice(){return salePrice;} public void setSalePrice(BigDecimal v){salePrice=v;}
    public LocalDate getExpiryDate(){return expiryDate;} public void setExpiryDate(LocalDate v){expiryDate=v;}
    public String getStatus(){return status;} public void setStatus(String v){status=v;}
}
