package model;

import java.math.BigDecimal;

public class GioHang {
    private String email;
    private String maSP;
    private String tenSP;
    private String anhSP;
    private int soLuong;
    private BigDecimal giaBan;


    public GioHang() {}

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getMaSP() { return maSP; }
    public void setMaSP(String maSP) { this.maSP = maSP; }

    public String getTenSP() { return tenSP; }
    public void setTenSP(String tenSP) { this.tenSP = tenSP; }

    public String getAnhSP() { return anhSP; }
    public void setAnhSP(String anhSP) { this.anhSP = anhSP; }

    public int getSoLuong() { return soLuong; }
    public void setSoLuong(int soLuong) { this.soLuong = soLuong; }

    public BigDecimal getGiaBan() { return giaBan; }
    public void setGiaBan(BigDecimal giaBan) { this.giaBan = giaBan; }
}