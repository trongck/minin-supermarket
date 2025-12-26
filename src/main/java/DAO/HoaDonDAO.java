package DAO;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import model.ChiTietHoaDon;
import model.HoaDon;

public class HoaDonDAO {
    

     //Tạo hóa đơn mới với phương thức thanh toán
     
    public String taoHoaDon(String email, String phuongThucThanhToan) {
        String maHoaDon = "HD-" + UUID.randomUUID().toString().substring(0, 10);
        String sql = "INSERT INTO invoices (MaHoaDon, Email, NgayTao, TrangThai, PhuongThucTT) VALUES (?, ?, NOW(), 'pending', ?)";
        
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, maHoaDon);
            ps.setString(2, email);
            ps.setString(3, phuongThucThanhToan);
            
            int inserted = ps.executeUpdate();
            if (inserted > 0) {
                System.out.println("✅ Tạo hóa đơn thành công: " + maHoaDon);
                return maHoaDon;
            }
        } catch (SQLException e) {
            System.err.println("❌ Lỗi tạo hóa đơn:");
            e.printStackTrace();
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
        return null;
    }
    
   
     // Thêm chi tiết hóa đơn
         public boolean themChiTietHoaDon(String maHoaDon, String maSP, String tenSP, String anhSP, 
                                     int soLuong, BigDecimal donGia) {
        String sql = "INSERT INTO invoice_details (MaHoaDon, MaSP, TenSP, AnhSP, SoLuong, DonGia) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";
        
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, maHoaDon);
            ps.setString(2, maSP);
            ps.setString(3, tenSP);
            ps.setString(4, anhSP);
            ps.setInt(5, soLuong);
            ps.setBigDecimal(6, donGia);
            
            int inserted = ps.executeUpdate();
            return inserted > 0;
        } catch (SQLException e) {
            System.err.println("❌ Lỗi thêm chi tiết hóa đơn:");
            e.printStackTrace();
            return false;
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    }
    
     //Cập nhật tổng tiền hóa đơn
     
    public boolean capNhatTongTien(String maHoaDon) {
        String sql = "UPDATE invoices SET TongTien = (SELECT SUM(SoLuong * DonGia) FROM invoice_details WHERE MaHoaDon = ?) WHERE MaHoaDon = ?";
        
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, maHoaDon);
            ps.setString(2, maHoaDon);
            
            int updated = ps.executeUpdate();
            return updated > 0;
        } catch (SQLException e) {
            System.err.println("❌ Lỗi cập nhật tổng tiền:");
            e.printStackTrace();
            return false;
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    }
    
   
     // Lấy danh sách hóa đơn của user
     
    public List<HoaDon> getDanhSachHoaDon(String email) {
        List<HoaDon> danhSach = new ArrayList<>();
        String sql = "SELECT * FROM invoices WHERE Email = ? ORDER BY NgayTao DESC";
        
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                HoaDon hd = new HoaDon();
                hd.setMaHoaDon(rs.getString("MaHoaDon"));
                hd.setEmail(rs.getString("Email"));
                hd.setNgayTao(rs.getTimestamp("NgayTao"));
                hd.setTongTien(rs.getBigDecimal("TongTien"));
                hd.setTrangThai(rs.getString("TrangThai"));
                hd.setPhuongThucTT(rs.getString("PhuongThucTT")); 
                // Lấy chi tiết hóa đơn
                hd.setDanhSachChiTiet(getChiTietHoaDon(hd.getMaHoaDon()));
                
                danhSach.add(hd);
            }
        } catch (SQLException e) {
            System.err.println("❌ Lỗi lấy danh sách hóa đơn:");
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
        
        return danhSach;
    }
    
    
    // Lấy chi tiết hóa đơn
     
    public List<ChiTietHoaDon> getChiTietHoaDon(String maHoaDon) {
        List<ChiTietHoaDon> danhSach = new ArrayList<>();
        String sql = "SELECT * FROM invoice_details WHERE MaHoaDon = ?";
        
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, maHoaDon);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                ChiTietHoaDon ct = new ChiTietHoaDon();
                ct.setMaHoaDon(rs.getString("MaHoaDon"));
                ct.setMaSP(rs.getString("MaSP"));
                ct.setTenSP(rs.getString("TenSP"));
                ct.setAnhSP(rs.getString("AnhSP"));
                ct.setSoLuong(rs.getInt("SoLuong"));
                ct.setDonGia(rs.getBigDecimal("DonGia"));
                
                // Tính thành tiền
                BigDecimal thanhTien = ct.getDonGia().multiply(new BigDecimal(ct.getSoLuong()));
                ct.setThanhTien(thanhTien);
                
                danhSach.add(ct);
            }
        } catch (SQLException e) {
            System.err.println("❌ Lỗi lấy chi tiết hóa đơn:");
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
        
        return danhSach;
    }
    

    
     // Kiểm tra đơn hàng có thuộc về user không
     
    public boolean kiemTraDonHangCuaUser(String maHoaDon, String email) {
        String sql = "SELECT COUNT(*) FROM invoices WHERE MaHoaDon = ? AND Email = ?";
        
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, maHoaDon);
            ps.setString(2, email);
            
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            System.err.println("❌ Lỗi kiểm tra đơn hàng:");
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
        
        return false;
    }

    
     // Lấy trạng thái đơn hàng
     
    public String getTrangThaiDonHang(String maHoaDon) {
        String sql = "SELECT TrangThai FROM invoices WHERE MaHoaDon = ?";
        
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, maHoaDon);
            
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("TrangThai");
            }
        } catch (SQLException e) {
            System.err.println("❌ Lỗi lấy trạng thái đơn hàng:");
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
        
        return null;
    }
    
    
     //Hủy đơn hàng - Cập nhật trạng thái thành 'cancelled'
     
   
    public boolean huyDonHang(String maHoaDon) {
        Connection conn = null;
        PreparedStatement psDetail = null;
        PreparedStatement psInvoice = null;
        
        // SQL xóa chi tiết hóa đơn trước (bảng con)
        String sqlDeleteDetails = "DELETE FROM invoice_details WHERE MaHoaDon = ?";
        
        // SQL xóa hóa đơn (bảng cha)
        String sqlDeleteInvoice = "DELETE FROM invoices WHERE MaHoaDon = ?";
        
        try {
            conn = DBConnection.getConnection();
            
          
            conn.setAutoCommit(false);
            
            //  Xóa chi tiết hóa đơn trước
            psDetail = conn.prepareStatement(sqlDeleteDetails);
            psDetail.setString(1, maHoaDon);
            int detailsDeleted = psDetail.executeUpdate();
            System.out.println("🗑️ Đã xóa " + detailsDeleted + " chi tiết hóa đơn");
            
            //  Xóa hóa đơn
            psInvoice = conn.prepareStatement(sqlDeleteInvoice);
            psInvoice.setString(1, maHoaDon);
            int invoiceDeleted = psInvoice.executeUpdate();
            System.out.println("🗑️ Đã xóa hóa đơn: " + maHoaDon);
            
        
            conn.commit();
            
            return invoiceDeleted > 0;
            
        } catch (SQLException e) {
            System.err.println("❌ Lỗi khi xóa đơn hàng:");
            e.printStackTrace();
            
     
            try {
                if (conn != null) {
                    conn.rollback();
                    System.err.println("⚠️ Đã rollback transaction");
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            
            return false;
            
        } finally {
            try { 
                if (psDetail != null) psDetail.close(); 
            } catch (SQLException e) { 
                e.printStackTrace(); 
            }
            
            try { 
                if (psInvoice != null) psInvoice.close(); 
            } catch (SQLException e) { 
                e.printStackTrace(); 
            }
            
            try { 
                if (conn != null) {
                    conn.setAutoCommit(true); 
                    conn.close(); 
                }
            } catch (SQLException e) { 
                e.printStackTrace(); 
            }
        }
    }
}