package model;

import java.math.BigDecimal;

public class ChiTietHoaDon {

    private String maHoaDon; 
    private String maSP;     
    
    
    private String tenSP;
    private String anhSP;
    private int soLuong;
    private BigDecimal donGia; 
    
    private BigDecimal thanhTien; 
   

   
    public ChiTietHoaDon() {
    }

   
    public ChiTietHoaDon(String maHoaDon, String maSP, String tenSP, String anhSP, int soLuong, BigDecimal donGia, BigDecimal thanhTien) {
        this.maHoaDon = maHoaDon;
        this.maSP = maSP;
        this.tenSP = tenSP;
        this.anhSP = anhSP;
        this.soLuong = soLuong;
        this.donGia = donGia;
        this.thanhTien = thanhTien;
           }

  
    
    public String getMaHoaDon() {
        return maHoaDon;
    }

    public void setMaHoaDon(String maHoaDon) {
        this.maHoaDon = maHoaDon;
    }

    public String getMaSP() {
        return maSP;
    }

    public void setMaSP(String maSP) {
        this.maSP = maSP;
    }

    public String getTenSP() {
        return tenSP;
    }

    public void setTenSP(String tenSP) {
        this.tenSP = tenSP;
    }

    public String getAnhSP() {
        return anhSP;
    }

    public void setAnhSP(String anhSP) {
        this.anhSP = anhSP;
    }

    public int getSoLuong() {
        return soLuong;
    }

    public void setSoLuong(int soLuong) {
        this.soLuong = soLuong;
    }

    public BigDecimal getDonGia() {
        return donGia;
    }

    public void setDonGia(BigDecimal donGia) {
        this.donGia = donGia;
    }

    public BigDecimal getThanhTien() {
        return thanhTien;
    }

    public void setThanhTien(BigDecimal thanhTien) {
        this.thanhTien = thanhTien;
    }

}