
package model;

import java.io.Serializable;
import java.math.BigDecimal;

public class SanPham implements Serializable {
    private static final long serialVersionUID = 1L;

    private String maSP;
    private String tenSP;
    private BigDecimal sosao;
    private int solg; 
    private BigDecimal giagoc;
    private BigDecimal giaban;
    private String loai;
    private String mota;
    private String dacdiem; 
    private String anhsp; 

    public SanPham() {
    }

    
    public SanPham(String maSP, String tenSP, BigDecimal sosao, int solg, BigDecimal giagoc, BigDecimal giaban, String loai, String mota, String dacdiem, String anhsp) {
        this.maSP = maSP;
        this.tenSP = tenSP;
        this.sosao = sosao;
        this.solg = solg;
        this.giagoc = giagoc;
        this.giaban = giaban;
        this.loai = loai;
        this.mota = mota;
        this.dacdiem = dacdiem;
        this.anhsp = anhsp;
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

    public BigDecimal getSosao() {
        return sosao;
    }

    public void setSosao(BigDecimal sosao) {
        this.sosao = sosao;
    }

    public int getSolg() {
        return solg;
    }

    public void setSolg(int solg) {
        this.solg = solg;
    }

    public BigDecimal getGiagoc() {
        return giagoc;
    }

    public void setGiagoc(BigDecimal giagoc) {
        this.giagoc = giagoc;
    }

    public BigDecimal getGiaban() {
        return giaban;
    }

    public void setGiaban(BigDecimal giaban) {
        this.giaban = giaban;
    }

    public String getLoai() {
        return loai;
    }

    public void setLoai(String loai) {
        this.loai = loai;
    }

    public String getMota() {
        return mota;
    }

    public void setMota(String mota) {
        this.mota = mota;
    }

    public String getDacdiem() {
        return dacdiem;
    }

    public void setDacdiem(String dacdiem) {
        this.dacdiem = dacdiem;
    }

    public String getAnhsp() {
        return anhsp;
    }

    public void setAnhsp(String anhsp) {
        this.anhsp = anhsp;
    }

    // Phương thức tiện ích để lấy chuỗi hiển thị số sao
    @SuppressWarnings("deprecation")
	public String getSosaoStr() {
        if (sosao == null) return "";
        int rating = sosao.setScale(0, BigDecimal.ROUND_HALF_UP).intValue(); // Làm tròn đến số nguyên gần nhất
        StringBuilder stars = new StringBuilder();
        for (int i = 0; i < 5; i++) {
            stars.append(i < rating ? "★" : "☆");
        }
        return stars.toString() + " (" + sosao.stripTrailingZeros().toPlainString() + "/5)";
    }

    @Override
    public String toString() {
        return "SanPham{" +
               "maSP='" + maSP + '\'' +
               ", tenSP='" + tenSP + '\'' +
               ", giaban=" + giaban +
               '}';
    }
}