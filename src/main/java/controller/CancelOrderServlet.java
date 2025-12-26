package controller;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import DAO.HoaDonDAO;
import model.User;

@WebServlet("/CancelOrderServlet")
public class CancelOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private HoaDonDAO hoaDonDAO = new HoaDonDAO();


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession(false);
        User loggedInUser = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

        if (loggedInUser == null) {
            out.print("{\"status\": \"not_logged_in\", \"message\": \"Vui lòng đăng nhập\"}");
            out.flush();
            return;
        }

        String maHoaDon = request.getParameter("maHoaDon");

        if (maHoaDon == null || maHoaDon.trim().isEmpty()) {
            out.print("{\"status\": \"error\", \"message\": \"Mã hóa đơn không hợp lệ\"}");
            out.flush();
            return;
        }

        try {
            // Kiểm tra đơn hàng có thuộc về user này không
            if (!hoaDonDAO.kiemTraDonHangCuaUser(maHoaDon, loggedInUser.getEmail())) {
                out.print("{\"status\": \"error\", \"message\": \"Bạn không có quyền hủy đơn hàng này\"}");
                out.flush();
                return;
            }

            // Kiểm tra trạng thái đơn hàng (chỉ hủy được pending hoặc processing)
            String trangThai = hoaDonDAO.getTrangThaiDonHang(maHoaDon);
            if (trangThai == null) {
                out.print("{\"status\": \"error\", \"message\": \"Không tìm thấy đơn hàng\"}");
                out.flush();
                return;
            }

            if (!trangThai.equals("pending") && !trangThai.equals("processing")) {
                out.print("{\"status\": \"error\", \"message\": \"Không thể hủy đơn hàng đã được xử lý\"}");
                out.flush();
                return;
            }

            // Thực hiện hủy đơn hàng
            boolean success = hoaDonDAO.huyDonHang(maHoaDon);

            if (success) {
                System.out.println("✅ Đã hủy đơn hàng: " + maHoaDon);
                out.print("{\"status\": \"success\", \"message\": \"Đã hủy đơn hàng thành công\"}");
            } else {
                out.print("{\"status\": \"error\", \"message\": \"Không thể hủy đơn hàng\"}");
            }

        } catch (Exception e) {
            System.err.println("❌ Lỗi khi hủy đơn hàng:");
            e.printStackTrace();
            out.print("{\"status\": \"error\", \"message\": \"Lỗi server: " + e.getMessage() + "\"}");
        }

        out.flush();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}