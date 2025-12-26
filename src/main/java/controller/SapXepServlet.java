package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import DAO.SapXepDAO;
import model.SanPham;
import DAO.DBConnection;
import java.math.BigDecimal;

@WebServlet("/SapXepServlet")
public class SapXepServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        // 1. Lấy TẤT CẢ tham số từ form
        String category = request.getParameter("category");
        String sortOrder = request.getParameter("sortOrder");
        String ratingStr = request.getParameter("rating");
        String priceRange = request.getParameter("priceRange");
        String keyword = request.getParameter("keyword");
        // 2. Xử lý giá trị mặc định
        if (category == null || category.isEmpty()) {
            category = "tatcasanpham";
        }
       

        // Đánh giá sao
        Integer minRating = null;
        if (ratingStr != null && !ratingStr.isEmpty()) {
            try {
                minRating = Integer.parseInt(ratingStr);
            } catch (NumberFormatException e) {
                minRating = null;
            }
        }

        // Khoảng giá
        BigDecimal minPrice = null;
        BigDecimal maxPrice = null;
        if (priceRange != null && !priceRange.isEmpty()) {
            String[] prices = priceRange.split("-");
            try {
                if (prices.length >= 1) {
                    minPrice = new BigDecimal(prices[0]);
                }
                if (prices.length >= 2) {
                    maxPrice = new BigDecimal(prices[1]);
                }
            } catch (NumberFormatException e) {
                minPrice = null;
                maxPrice = null;
            }
        }
        
        try {
            SapXepDAO dao = new SapXepDAO(DBConnection.getConnection());
          
            // Gọi hàm getFilteredProducts
            List<SanPham> listSP = dao.getFilteredProducts(category, sortOrder, minPrice, maxPrice, minRating,keyword);
            
            request.setAttribute("listSanPham", listSP);
            
            // Gửi thêm thông tin về category và filters để JSP hiển thị
            request.setAttribute("currentCategory", category);
            request.setAttribute("currentSortOrder", sortOrder);
            request.setAttribute("currentRating", ratingStr);
            request.setAttribute("currentPriceRange", priceRange);
            request.setAttribute("currentKeyword", keyword);
         
            
            // Forward đến trang JSP tương ứng
            String forwardPage = getJspPathForCategory(category);
            
            //  Chống cache trình duyệt
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);

            request.getRequestDispatcher(forwardPage).forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                             "Lỗi xử lý lọc/sắp xếp: " + e.getMessage());
        }
    }
    
    
     // Hàm trả về đường dẫn JSP cho từng category 
     
    private String getJspPathForCategory(String category) {
        switch (category) {
        	case "phobien":
        		 return "/product/sanphamphobien/sanphamphobien.jsp"; 
        	case "dientu":
                return "/product/dientu/dientu.jsp";
            case "mipham":
                return "/product/mipham/mipham.jsp";
            case "quanao":
                return "/product/quanao/quanao.jsp";
            case "dogiadung":
                return "/product/dogiadung/dogiadung.jsp";
            case "phukienthoitrang":
                return "/product/phukienthoitrang/phukienthoitrang.jsp";
            case "hot":
                return "/product/sanphamhot/sanphamhot.jsp";
            case "flastsale":
                return "/product/flastsale/flastsale.jsp";
            case "timkiem":
                return "/timkiem.jsp";
            case "tatcasanpham":
            default:
                return "/product/allsanpham/allsanpham.jsp";
        }
    }
}