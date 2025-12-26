package DAO;

import model.SanPham;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class FlashSaleDAO {

    public List<SanPham> getFlashSaleSanPham(int limit) {
        List<SanPham> danhSachSP = new ArrayList<>();
        
       
        String sql = "SELECT p.MaSP, p.TenSP, p.Sosao, p.Solg, p.Giagoc, p.Giaban, p.Loai, " +
                     "pd.Mota, pd.Dacdiem, pd.Anhsp, " +
                     "((p.Giagoc - p.Giaban) / p.Giagoc) AS discount_percent " + 
                     "FROM products p JOIN product_detail pd ON p.MaSP = pd.MaSP " +
                     "WHERE p.Giagoc > p.Giaban " +
                     "ORDER BY discount_percent DESC " + 
                     "LIMIT ?"; 

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            if (conn == null) {
                System.err.println("Không thể kết nối CSDL (FlashSaleDAO).");
                return danhSachSP; 
            }

            ps = conn.prepareStatement(sql);
            ps.setInt(1, limit); 

            rs = ps.executeQuery();

            while (rs.next()) {
                SanPham sp = new SanPham();
                sp.setMaSP(rs.getString("MaSP"));
                sp.setTenSP(rs.getString("TenSP"));
                sp.setSosao(rs.getBigDecimal("Sosao"));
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
             System.out.println("Lấy thành công " + danhSachSP.size() + " sản phẩm Flash Sale.");

        } catch (SQLException e) {
            System.err.println("Lỗi khi lấy danh sách sản phẩm Flash Sale: ");
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            DBConnection.closeConnection(conn); 
        }

        return danhSachSP;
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