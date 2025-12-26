package model;

import java.math.BigDecimal;
import java.sql.Timestamp; 
import java.util.List;

public class HoaDon {

    private String maHoaDon; 
    private String email;    
    private Timestamp ngayTao;
    private BigDecimal tongTien;
    private String trangThai;
    private String phuongThucTT;

    
    private List<ChiTietHoaDon> danhSachChiTiet;

  
    public HoaDon() {
    }

   
    public HoaDon(String maHoaDon, String email, Timestamp ngayTao, BigDecimal tongTien, String trangThai,String phuongThucTT) {
        this.maHoaDon = maHoaDon;
        this.email = email;
        this.ngayTao = ngayTao;
        this.tongTien = tongTien;
        this.trangThai = trangThai;
        this.phuongThucTT = phuongThucTT;
    }

   

    public String getMaHoaDon() {
        return maHoaDon;
    }

    public String getPhuongThucTT() {
		return phuongThucTT;
	}

	public void setPhuongThucTT(String phuongThucTT) {
		this.phuongThucTT = phuongThucTT;
	}

	public void setMaHoaDon(String maHoaDon) {
        this.maHoaDon = maHoaDon;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public Timestamp getNgayTao() {
        return ngayTao;
    }

    public void setNgayTao(Timestamp ngayTao) {
        this.ngayTao = ngayTao;
    }

    public BigDecimal getTongTien() {
        return tongTien;
    }

    public void setTongTien(BigDecimal tongTien) {
        this.tongTien = tongTien;
    }

    public String getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(String trangThai) {
        this.trangThai = trangThai;
    }

    public List<ChiTietHoaDon> getDanhSachChiTiet() {
        return danhSachChiTiet;
    }

    public void setDanhSachChiTiet(List<ChiTietHoaDon> danhSachChiTiet) {
        this.danhSachChiTiet = danhSachChiTiet;
    }
}