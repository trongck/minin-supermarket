package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Arrays;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.google.gson.Gson;
import DAO.GioHangDAO;
import model.GioHang;
import model.User;

@WebServlet("/GioHangServlet")
public class GioHangServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private GioHangDAO cartDAO = new GioHangDAO();
	private Gson gson = new Gson();


	// xem giỏ hàng (action=view)

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		response.setContentType("application/json");
		response.setCharacterEncoding("UTF-8");
		PrintWriter out = response.getWriter();

		HttpSession session = request.getSession(false);
		User loggedInUser = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

		if (loggedInUser == null) {
			System.out.println("❌ Chưa đăng nhập - không thể xem giỏ hàng");
			out.print("{\"status\": \"not_logged_in\"}");
			out.flush();
			return;
		}

		String action = request.getParameter("action");
		if ("view".equals(action)) {
			List<GioHang> cartItems = cartDAO.getCartItems(loggedInUser.getEmail());
			if (cartItems != null && !cartItems.isEmpty()) {
				out.print("{\"status\": \"success\", \"items\": " + gson.toJson(cartItems) + "}");
				System.out.println("✅ Trả về " + cartItems.size() + " sản phẩm trong giỏ hàng");
			} else {
				out.print("{\"status\": \"empty\"}");
				System.out.println("🛒 Giỏ hàng trống");
			}
			out.flush();
		}
	}

	
	 // thêm (add), xóa (remove), và thanh toán (checkout)
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		response.setContentType("application/json");
		response.setCharacterEncoding("UTF-8");
		PrintWriter out = response.getWriter();

		HttpSession session = request.getSession(false);
		User loggedInUser = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

		if (loggedInUser == null) {
			System.out.println("❌ Chưa đăng nhập - không thể thêm vào giỏ hàng");
			out.print("{\"status\": \"not_logged_in\"}");
			out.flush();
			return;
		}

		String action = request.getParameter("action");
		String maSP = request.getParameter("maSP");

		System.out.println(
				"📝 GioHangServlet - Action: " + action + ", MaSP: " + maSP + ", User: " + loggedInUser.getEmail());

		if ("add".equals(action)) {
			try {
				boolean success = cartDAO.addToCart(loggedInUser.getEmail(), maSP);
				if (success) {
					System.out.println("✅ Thêm vào giỏ hàng thành công");
					out.print("{\"status\": \"success\", \"message\": \"Đã thêm vào giỏ hàng\"}");
				} else {
					System.out.println("❌ Thêm vào giỏ hàng thất bại");
					out.print("{\"status\": \"error\", \"message\": \"Không thể thêm sản phẩm.\"}");
				}
			} catch (Exception e) {
				System.out.println("💥 Lỗi trong addToCart: " + e.getMessage());
				e.printStackTrace();
				out.print("{\"status\": \"error\", \"message\": \"Lỗi server: " + e.getMessage() + "\"}");
			}
		} else if ("update".equals(action)) {
			// Xử lý cập nhật số lượng
			String quantityStr = request.getParameter("quantity");

			if (quantityStr == null || quantityStr.isEmpty()) {
				out.print("{\"status\": \"error\", \"message\": \"Thiếu tham số quantity\"}");
				out.flush();
				return;
			}

			try {
				int newQuantity = Integer.parseInt(quantityStr);

				if (newQuantity < 1) {
					out.print("{\"status\": \"error\", \"message\": \"Số lượng phải lớn hơn 0\"}");
					out.flush();
					return;
				}

				boolean success = cartDAO.updateCartQuantity(loggedInUser.getEmail(), maSP, newQuantity);

				if (success) {
					System.out.println("✅ Cập nhật số lượng thành công: " + maSP + " -> " + newQuantity);
					out.print("{\"status\": \"success\", \"message\": \"Đã cập nhật số lượng\"}");
				} else {
					System.out.println("❌ Cập nhật số lượng thất bại");
					out.print("{\"status\": \"error\", \"message\": \"Không thể cập nhật số lượng\"}");
				}

			} catch (NumberFormatException e) {
				out.print("{\"status\": \"error\", \"message\": \"Số lượng không hợp lệ\"}");
			}
		} else if ("remove".equals(action)) {
			boolean success = cartDAO.removeFromCart(loggedInUser.getEmail(), maSP);
			if (success) {
				out.print("{\"status\": \"success\"}");
			} else {
				out.print("{\"status\": \"error\", \"message\": \"Không thể xóa sản phẩm.\"}");
			}
		} else if ("checkout".equals(action)) {
		    String items = request.getParameter("items");
		    String phuongThucTT = request.getParameter("phuongThucTT"); 
		    
		    if (items != null && !items.isEmpty()) {
		        List<String> maSPList = Arrays.asList(items.split(","));
		        
		      
		        boolean success = cartDAO.processCheckoutWithPayment(loggedInUser.getEmail(), maSPList, phuongThucTT);
		        
		        if (success) {
		            out.print("{\"status\": \"success\", \"message\": \"Thanh toán thành công! Đơn hàng của bạn đang được xử lý.\"}");
		        } else {
		            out.print("{\"status\": \"error\", \"message\": \"Quá trình thanh toán xảy ra lỗi.\"}");
		        }
		    } else {
		        out.print("{\"status\": \"error\", \"message\": \"Không có sản phẩm nào được chọn.\"}");
		    }
		}
		out.flush();
	}
}