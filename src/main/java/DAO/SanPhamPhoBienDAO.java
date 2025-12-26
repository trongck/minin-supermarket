
package DAO;

import model.SanPham;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SanPhamPhoBienDAO {

   
    public List<SanPham> getSanPhamPhoBien(int limit) {
        List<SanPham> danhSachSP = new ArrayList<>();
       
        String sql = "SELECT p.MaSP, p.TenSP, p.Sosao, p.Solg, p.Giagoc, p.Giaban, p.Loai, " +
                     "pd.Mota, pd.Dacdiem, pd.Anhsp " +
                     "FROM products p JOIN product_detail pd ON p.MaSP = pd.MaSP " +
                     "ORDER BY p.Sosao DESC , p.Solg DESC  " + 
                     "LIMIT ?"; 

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            if (conn == null) {
                System.err.println("Không thể kết nối đến CSDL.");
                return danhSachSP; 
            }

            ps = conn.prepareStatement(sql);
            ps.setInt(1, limit); 

            rs = ps.executeQuery();

            while (rs.next()) {
                SanPham sp = new SanPham();
                sp.setMaSP(rs.getString("MaSP"));
                sp.setTenSP(rs.getString("TenSP"));
                
                BigDecimal sosao = rs.getBigDecimal("Sosao");
                sp.setSosao(sosao);
                sp.setSolg(rs.getInt("Solg"));
                sp.setGiagoc(rs.getBigDecimal("Giagoc"));
                sp.setGiaban(rs.getBigDecimal("Giaban"));
                sp.setLoai(rs.getString("Loai"));
                sp.setMota(rs.getString("Mota"));
                sp.setDacdiem(rs.getString("Dacdiem"));

               
                String anhgoc = rs.getString("Anhsp");
                if (anhgoc != null && !anhgoc.isEmpty()) {
                   
                     sp.setAnhsp(adjustImagePath(anhgoc, sp.getLoai())); 
                } else {
                    sp.setAnhsp("images/placeholder.png"); 
                }


                danhSachSP.add(sp);
            }
             System.out.println("Lấy thành công " + danhSachSP.size() + " sản phẩm phổ biến.");

        } catch (SQLException e) {
            System.err.println("Lỗi khi lấy danh sách sản phẩm phổ biến: ");
            e.printStackTrace();
        } finally {
           
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            DBConnection.closeConnection(conn);
        }

        return danhSachSP;
    }

    //hàm lấy chi tiet san pham
    public SanPham getSanPhamChiTietByMaSP(String maSP) {
        SanPham sanPham = null;
        String sql = "SELECT p.MaSP, p.TenSP, p.Sosao, p.Solg, p.Giagoc, p.Giaban, p.Loai, " +
                     "pd.Mota, pd.Dacdiem, pd.Anhsp " +
                     "FROM products p JOIN product_detail pd ON p.MaSP = pd.MaSP " +
                     "WHERE p.MaSP = ?"; 

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            if (conn == null) {
                System.err.println("Không thể kết nối CSDL để lấy chi tiết SP.");
                return null;
            }

            ps = conn.prepareStatement(sql);
            ps.setString(1, maSP); 

            rs = ps.executeQuery();

            if (rs.next()) {
                sanPham = new SanPham();
                sanPham.setMaSP(rs.getString("MaSP"));
                sanPham.setTenSP(rs.getString("TenSP"));
                sanPham.setSosao(rs.getBigDecimal("Sosao"));
                sanPham.setSolg(rs.getInt("Solg"));
                sanPham.setGiagoc(rs.getBigDecimal("Giagoc"));
                sanPham.setGiaban(rs.getBigDecimal("Giaban"));
                sanPham.setLoai(rs.getString("Loai"));
                sanPham.setMota(rs.getString("Mota"));
                sanPham.setDacdiem(rs.getString("Dacdiem")); 

                String anhgoc = rs.getString("Anhsp");
                if (anhgoc != null && !anhgoc.isEmpty()) {
                   
                    sanPham.setAnhsp(adjustImagePath(anhgoc, sanPham.getLoai()));
                } else {
                    sanPham.setAnhsp("images/placeholder.png");
                }
                System.out.println("Đã tìm thấy chi tiết sản phẩm: " + maSP);
            } else {
                 System.out.println("Không tìm thấy sản phẩm chi tiết với mã: " + maSP);
            }

        } catch (SQLException e) {
            System.err.println("Lỗi SQL khi lấy chi tiết sản phẩm: " + maSP);
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            DBConnection.closeConnection(conn);
        }

        return sanPham;
    }
    
    private String adjustImagePath(String dbPath, String category) {
        
       
        if (dbPath == null || dbPath.trim().isEmpty() || category == null || category.trim().isEmpty()) {
            return "images/placeholder.png"; 
        }
        
        
        if (dbPath.startsWith("img/")) {
            dbPath = dbPath.substring(4);
        }
        
       
        return String.format("product/%s/img/%s", category.toLowerCase(), dbPath);
    }
    
    
}