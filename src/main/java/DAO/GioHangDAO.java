package DAO;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import model.GioHang;

public class GioHangDAO {
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    public boolean addToCart(String email, String maSP) {
        System.out.println("========================================");
        System.out.println("🛒 START addToCart");
        System.out.println("📧 Email: " + email);
        System.out.println("🏷️  MaSP: " + maSP);
        System.out.println("========================================");
        
        String checkQuery = "SELECT * FROM cart WHERE Email = ? AND MaSP = ?";
        String productQuery = "SELECT p.TenSP, p.Giaban, p.Loai, pd.Anhsp " +
                             "FROM products p " +
                             "LEFT JOIN product_detail pd ON p.MaSP = pd.MaSP " +
                             "WHERE p.MaSP = ?";
        String insertQuery = "INSERT INTO cart (Email, MaSP, TenSP, AnhSP, SoLuong, GiaBan, NgayThem) " +
                            "VALUES (?, ?, ?, ?, 1, ?, NOW())";
        String updateQuery = "UPDATE cart SET SoLuong = SoLuong + 1 WHERE Email = ? AND MaSP = ?";

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
         
            conn = DBConnection.getConnection();
            if (conn == null) {
                System.out.println("❌ FAILED: Không thể kết nối database");
                return false;
            }
            System.out.println("✅ Kết nối database thành công");

            // KIỂM TRA SẢN PHẨM ĐÃ CÓ TRONG GIỎ CHƯA
            System.out.println("\n🔍 Kiểm tra sản phẩm trong giỏ hàng...");
            ps = conn.prepareStatement(checkQuery);
            ps.setString(1, email);
            ps.setString(2, maSP);
            rs = ps.executeQuery();

            if (rs.next()) {
                // SẢN PHẨM ĐÃ TỒN TẠI - TĂNG SỐ LƯỢNG
                System.out.println("📦 Sản phẩm đã có trong giỏ");
                rs.close();
                ps.close();
                
                System.out.println("🔄 Thực hiện UPDATE số lượng...");
                ps = conn.prepareStatement(updateQuery);
                ps.setString(1, email);
                ps.setString(2, maSP);
                
                int updated = ps.executeUpdate();
                System.out.println("✅ UPDATE: " + updated + " dòng");
                System.out.println("========================================");
                return updated > 0;
                
            } else {
                // SẢN PHẨM CHƯA CÓ - THÊM MỚI
                System.out.println("🆕 Sản phẩm chưa có trong giỏ");
                rs.close();
                ps.close();
                
                // 3. LẤY THÔNG TIN SẢN PHẨM
                System.out.println("\n🔍 Lấy thông tin sản phẩm từ database...");
                System.out.println("📝 Query: " + productQuery);
                System.out.println("📝 Param: " + maSP);
                
                ps = conn.prepareStatement(productQuery);
                ps.setString(1, maSP);
                ResultSet rsProd = ps.executeQuery();
                
                if (rsProd.next()) {
                    String tenSP = rsProd.getString("TenSP");
                    BigDecimal giaBan = rsProd.getBigDecimal("Giaban");
                    String loaiSP = rsProd.getString("Loai");
                    String anhSP = rsProd.getString("Anhsp");
                    
                    System.out.println("✅ Tìm thấy sản phẩm:");
                    System.out.println("   📌 Tên: " + tenSP);
                    System.out.println("   💰 Giá: " + giaBan);
                    System.out.println("   🏷️  Loại: " + loaiSP);
                    System.out.println("   🖼️  Ảnh gốc: " + anhSP);
                    
                    // XỬ LÝ ĐƯỜNG DẪN ẢNH
                    if (anhSP != null && !anhSP.trim().isEmpty()) {
                        if (anhSP.startsWith("img/")) {
                            anhSP = anhSP.substring(4);
                        }
                        if (loaiSP != null && !loaiSP.trim().isEmpty()) {
                            anhSP = "product/" + loaiSP.toLowerCase() + "/img/" + anhSP;
                        } else {
                            anhSP = "images/placeholder.png";
                        }
                    } else {
                        anhSP = "images/placeholder.png";
                    }
                    
                    System.out.println("   🖼️  Ảnh xử lý: " + anhSP);
                    
                    rsProd.close();
                    ps.close();
                    
                    // THÊM VÀO GIỎ HÀNG
                    System.out.println("\n➕ Thực hiện INSERT vào giỏ hàng...");
                    System.out.println("📝 Query: " + insertQuery);
                    System.out.println("📝 Params:");
                    System.out.println("   1. Email: " + email);
                    System.out.println("   2. MaSP: " + maSP);
                    System.out.println("   3. TenSP: " + tenSP);
                    System.out.println("   4. AnhSP: " + anhSP);
                    System.out.println("   5. GiaBan: " + giaBan);
                    
                    ps = conn.prepareStatement(insertQuery);
                    ps.setString(1, email);
                    ps.setString(2, maSP);
                    ps.setString(3, tenSP);
                    ps.setString(4, anhSP);
                    ps.setBigDecimal(5, giaBan);
                    
                    int inserted = ps.executeUpdate();
                    System.out.println("✅ INSERT: " + inserted + " dòng");
                    System.out.println("========================================");
                    return inserted > 0;
                    
                } else {
                    System.out.println("❌ FAILED: Không tìm thấy sản phẩm với MaSP = " + maSP);
                    System.out.println("🔍 Kiểm tra:");
                    System.out.println("   1. Bảng 'products' có MaSP = '" + maSP + "' không?");
                    System.out.println("   2. Bảng 'product_detail' có MaSP = '" + maSP + "' không?");
                    System.out.println("========================================");
                    rsProd.close();
                    return false;
                }
            }
            
        } catch (SQLException e) {
            System.out.println("❌ SQL ERROR:");
            System.out.println("   Message: " + e.getMessage());
            System.out.println("   SQLState: " + e.getSQLState());
            System.out.println("   ErrorCode: " + e.getErrorCode());
            e.printStackTrace();
            System.out.println("========================================");
            return false;
            
        } catch (Exception e) {
            System.out.println("❌ GENERAL ERROR:");
            System.out.println("   Message: " + e.getMessage());
            e.printStackTrace();
            System.out.println("========================================");
            return false;
            
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    }    
    
    
    //cập nhật số lượng trong giỏ hàng
    public boolean updateCartQuantity(String email, String maSP, int newQuantity) {
        String query = "UPDATE cart SET SoLuong = ? WHERE Email = ? AND MaSP = ?";
        
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, newQuantity);
            ps.setString(2, email);
            ps.setString(3, maSP);
            
            int updated = ps.executeUpdate();
            System.out.println("✅ Cập nhật số lượng: " + updated + " dòng");
            return updated > 0;
            
        } catch (Exception e) {
            System.err.println("❌ Lỗi updateCartQuantity: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeConnections();
        }
    }

    // Lấy tất cả sản phẩm trong giỏ hàng của một người dùng.
    
    public List<GioHang> getCartItems(String email) {
        List<GioHang> list = new ArrayList<>();
        String query = "SELECT * FROM cart WHERE Email = ? ORDER BY NgayThem DESC";
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(query);
            ps.setString(1, email);
            rs = ps.executeQuery();
            while (rs.next()) {
                GioHang item = new GioHang();
                item.setEmail(rs.getString("Email"));
                item.setMaSP(rs.getString("MaSP"));
                item.setTenSP(rs.getString("TenSP"));
                item.setAnhSP(rs.getString("AnhSP"));
                item.setSoLuong(rs.getInt("SoLuong"));
                item.setGiaBan(rs.getBigDecimal("GiaBan"));
                list.add(item);
            }
            System.out.println("📥 Lấy được " + list.size() + " sản phẩm từ giỏ hàng");
        } catch (Exception e) {
            System.out.println("💥 Lỗi trong getCartItems: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeConnections();
        }
        return list;
    }

    
     // Xóa  sản phẩm khỏi giỏ hàng.
     
    public boolean removeFromCart(String email, String maSP) {
        String query = "DELETE FROM cart WHERE Email = ? AND MaSP = ?";
        try {
        	  conn = DBConnection.getConnection();
            ps = conn.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, maSP);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        } finally {
            closeConnections();
        }
    }

    /**
      Xử lý thanh toán: Chuyển các sản phẩm được chọn từ 'cart' sang
     'invoices' và 'invoice_details', sau đó xóa chúng khỏi 'cart'.
     Sử dụng transaction để đảm bảo toàn vẹn dữ liệu.
     */
    public boolean processCheckout(String email, List<String> maSPList) {
        String newMaHoaDon = "HD-" + UUID.randomUUID().toString().substring(0, 10);
        String insertInvoice = "INSERT INTO invoices (MaHoaDon, Email, NgayTao, TrangThai) VALUES (?, ?, NOW(), 'pending')";
        String getCartItem = "SELECT * FROM cart WHERE Email = ? AND MaSP = ?";
        String insertDetail = "INSERT INTO invoice_details (MaHoaDon, MaSP, TenSP, AnhSP, SoLuong, DonGia) VALUES (?, ?, ?, ?, ?, ?)";
        String deleteCartItem = "DELETE FROM cart WHERE Email = ? AND MaSP = ?";

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            //  Tạo một hóa đơn mới
            ps = conn.prepareStatement(insertInvoice);
            ps.setString(1, newMaHoaDon);
            ps.setString(2, email);
            ps.executeUpdate();
            ps.close();

            //  Chuyển từng sản phẩm từ giỏ hàng sang chi tiết hóa đơn
            for (String maSP : maSPList) {
                ps = conn.prepareStatement(getCartItem);
                ps.setString(1, email);
                ps.setString(2, maSP);
                rs = ps.executeQuery();
                
                if (rs.next()) {
                    String tenSP = rs.getString("TenSP");
                    String anhSP = rs.getString("AnhSP");
                    int soLuong = rs.getInt("SoLuong"); 
                    BigDecimal giaBan = rs.getBigDecimal("GiaBan");
                    
                    System.out.println("📦 Thanh toán: " + tenSP + " x " + soLuong);
                    
                    rs.close();
                    ps.close();
                    
                    // Thêm vào chi tiết hóa đơn
                    ps = conn.prepareStatement(insertDetail);
                    ps.setString(1, newMaHoaDon);
                    ps.setString(2, maSP);
                    ps.setString(3, tenSP);
                    ps.setString(4, anhSP);
                    ps.setInt(5, soLuong); 
                    ps.setBigDecimal(6, giaBan);
                    ps.executeUpdate();
                    ps.close();
                    
                    // Xóa khỏi giỏ hàng
                    ps = conn.prepareStatement(deleteCartItem);
                    ps.setString(1, email);
                    ps.setString(2, maSP);
                    ps.executeUpdate();
                    ps.close();
                } else {
                    rs.close();
                    ps.close();
                }
            }
            
            conn.commit();
            System.out.println("✅ Thanh toán thành công hóa đơn: " + newMaHoaDon);
            return true;
            
        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (conn != null) conn.rollback();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            return false;
        } finally {
            closeConnections();
        }
    }
    
    /**
     * Xử lý thanh toán với phương thức thanh toán
     */
    public boolean processCheckoutWithPayment(String email, List<String> maSPList, String phuongThucTT) {
        String getCartItem = "SELECT * FROM cart WHERE Email = ? AND MaSP = ?";
        String deleteCartItem = "DELETE FROM cart WHERE Email = ? AND MaSP = ?";

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // Tạo hóa đơn mới với phương thức thanh toán
            HoaDonDAO hoaDonDAO = new HoaDonDAO();
            String maHoaDon = hoaDonDAO.taoHoaDon(email, phuongThucTT);
            
            if (maHoaDon == null) {
                conn.rollback();
                return false;
            }

            //Chuyển từng sản phẩm từ giỏ hàng sang chi tiết hóa đơn
            for (String maSP : maSPList) {
                ps = conn.prepareStatement(getCartItem);
                ps.setString(1, email);
                ps.setString(2, maSP);
                rs = ps.executeQuery();
                
                if (rs.next()) {
                    String tenSP = rs.getString("TenSP");
                    String anhSP = rs.getString("AnhSP");
                    int soLuong = rs.getInt("SoLuong");
                    BigDecimal giaBan = rs.getBigDecimal("GiaBan");
                    
                    System.out.println("📦 Thanh toán: " + tenSP + " x " + soLuong);
                    
                    rs.close();
                    ps.close();
                    
                    // Thêm vào chi tiết hóa đơn
                    boolean themOK = hoaDonDAO.themChiTietHoaDon(maHoaDon, maSP, tenSP, anhSP, soLuong, giaBan);
                    if (!themOK) {
                        conn.rollback();
                        return false;
                    }
                    
                    // Xóa khỏi giỏ hàng
                    ps = conn.prepareStatement(deleteCartItem);
                    ps.setString(1, email);
                    ps.setString(2, maSP);
                    ps.executeUpdate();
                    ps.close();
                } else {
                    rs.close();
                    ps.close();
                }
            }
            
            // 3. Cập nhật tổng tiền hóa đơn
            hoaDonDAO.capNhatTongTien(maHoaDon);
            
            conn.commit();
            System.out.println("✅ Thanh toán thành công hóa đơn: " + maHoaDon);
            System.out.println("💳 Phương thức: " + phuongThucTT);
            return true;
            
        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (conn != null) conn.rollback();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
    
    // Hàm tiện ích để đóng kết nối
    private void closeConnections() {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (conn != null) conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}