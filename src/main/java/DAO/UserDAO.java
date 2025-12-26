package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import model.User; 

public class UserDAO {

    //kiểm tra đăng nhập
    public User validateLogin(String email, String password) {
        String sql = "SELECT * FROM account WHERE Email = ? AND Pass = ?"; 
        User user = null;
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            if (conn == null) return null; 

            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            rs = ps.executeQuery();

            if (rs.next()) {
               
                user = new User();
                user.setEmail(rs.getString("Email"));
                user.setName(rs.getString("Name")); 
               
                System.out.println("Login successful for user: " + user.getEmail());
            } else {
                 System.out.println("Login failed for email: " + email);
            }
        } catch (SQLException e) {
            System.err.println("Error during login validation for email: " + email);
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            DBConnection.closeConnection(conn); 
        }
        return user;
    }

 //sử dụng cho chức năng đăng kí
    public boolean registerUser(User user) {
        // Check if user already exists
        if (getUserByEmail(user.getEmail()) != null) {
            System.out.println("Registration failed: Email already exists - " + user.getEmail());
            return false; // Email already exists
        }

        String sql = "INSERT INTO account (Email, Pass, Name) VALUES (?, ?, ?)"; // Match column names
        Connection conn = null;
        PreparedStatement ps = null;
        boolean registrationSuccess = false;

        try {
            conn = DBConnection.getConnection();
             if (conn == null) return false; // Could not get connection

            ps = conn.prepareStatement(sql);
            ps.setString(1, user.getEmail());
            ps.setString(2, user.getPassword()); // Note: Hash the password before storing!
            ps.setString(3, user.getName());
            // Set other fields if necessary

            int rowsAffected = ps.executeUpdate();
            registrationSuccess = (rowsAffected > 0);
             if(registrationSuccess) {
                 System.out.println("Registration successful for user: " + user.getEmail());
             } else {
                 System.out.println("Registration failed (no rows affected) for user: " + user.getEmail());
             }

        } catch (SQLException e) {
            System.err.println("Error during user registration for email: " + user.getEmail());
            e.printStackTrace();
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            DBConnection.closeConnection(conn);
        }
        return registrationSuccess;
    }

    //lấy thông tin người dùng theo email
    public User getUserByEmail(String email) {
        String sql = "SELECT Email, Name FROM account WHERE Email = ?"; 
        User user = null;
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
             if (conn == null) return null;

            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            rs = ps.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setEmail(rs.getString("Email"));
                user.setName(rs.getString("Name"));
                // Don't retrieve password for security checks
            }
        } catch (SQLException e) {
             System.err.println("Error fetching user by email: " + email);
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            DBConnection.closeConnection(conn);
        }
        return user;
    }

    //lấy tất cả thông tin của người dùng
    public User getUserFullInfo(String email) {
        String sql = "SELECT * FROM account WHERE Email = ?";
        User user = null;
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            if (conn == null) return null;

            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            rs = ps.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setEmail(rs.getString("Email"));
                user.setName(rs.getString("Name"));
                user.setAvatar(rs.getString("Avatar"));
                user.setNgaySinh(rs.getDate("NgaySinh"));
                user.setGioiTinh(rs.getString("GioiTinh"));
                user.setDiaChi(rs.getString("DiaChi"));
                user.setSoDienThoai(rs.getString("SoDienThoai"));
            }
        } catch (SQLException e) {
            System.err.println("Error fetching full user info: " + email);
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            DBConnection.closeConnection(conn);
        }
        return user;
    }

    /**
     * Cập nhật thông tin user
     */
    public boolean updateUserInfo(User user) {
        String sql = "UPDATE account SET Name = ?, NgaySinh = ?, GioiTinh = ?, DiaChi = ?, SoDienThoai = ? WHERE Email = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        boolean success = false;

        try {
            conn = DBConnection.getConnection();
            if (conn == null) return false;

            ps = conn.prepareStatement(sql);
            ps.setString(1, user.getName());
            ps.setDate(2, user.getNgaySinh());
            ps.setString(3, user.getGioiTinh());
            ps.setString(4, user.getDiaChi());
            ps.setString(5, user.getSoDienThoai());
            ps.setString(6, user.getEmail());

            int rowsAffected = ps.executeUpdate();
            success = (rowsAffected > 0);
            
            if(success) {
                System.out.println("✅ Cập nhật thông tin user thành công: " + user.getEmail());
            }

        } catch (SQLException e) {
            System.err.println("❌ Lỗi cập nhật thông tin user: " + user.getEmail());
            e.printStackTrace();
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            DBConnection.closeConnection(conn);
        }
        return success;
    }

    /**
     * Cập nhật avatar
     */
    public boolean updateAvatar(String email, String avatarPath) {
        String sql = "UPDATE account SET Avatar = ? WHERE Email = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        boolean success = false;

        try {
            conn = DBConnection.getConnection();
            if (conn == null) return false;

            ps = conn.prepareStatement(sql);
            ps.setString(1, avatarPath);
            ps.setString(2, email);

            int rowsAffected = ps.executeUpdate();
            success = (rowsAffected > 0);
            
            if(success) {
                System.out.println("✅ Cập nhật avatar thành công: " + email);
            }

        } catch (SQLException e) {
            System.err.println("❌ Lỗi cập nhật avatar: " + email);
            e.printStackTrace();
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            DBConnection.closeConnection(conn);
        }
        return success;
    }

    /**
     * Kiểm tra user đã có địa chỉ chưa
     */
    public boolean kiemTraDiaChi(String email) {
        String sql = "SELECT DiaChi FROM account WHERE Email = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            if (conn == null) return false;

            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            rs = ps.executeQuery();

            if (rs.next()) {
                String diaChi = rs.getString("DiaChi");
                return diaChi != null && !diaChi.trim().isEmpty();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            DBConnection.closeConnection(conn);
        }
        return false;
    }
}