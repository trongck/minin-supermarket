package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import DAO.TimKiemDAO;
import model.SanPham;


@WebServlet("/timkiem")
public class TimKiemServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TimKiemDAO timKiemDAO;

    @Override
    public void init() {
        timKiemDAO = new TimKiemDAO();
    }

    
     //tìm kiếm và hiển thị kết quả
  
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Set encoding
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // Lấy các tham số từ request
        String keyword = request.getParameter("timkiem");
        String sortOrder = request.getParameter("sortOrder");
        String rating = request.getParameter("rating");
        String priceRange = request.getParameter("priceRange");

        System.out.println("=== TÌM KIẾM SẢN PHẨM ===");
        System.out.println("Keyword: " + keyword);
        System.out.println("Sort Order: " + sortOrder);
        System.out.println("Rating: " + rating);
        System.out.println("Price Range: " + priceRange);

        // Kiểm tra keyword
        if (keyword == null || keyword.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Vui lòng nhập từ khóa tìm kiếm");
            request.setAttribute("danhSachSanPham", null);
            request.getRequestDispatcher("timkiem.jsp").forward(request, response);
            return;
        }

        // Thực hiện tìm kiếm
        List<SanPham> danhSachSanPham = timKiemDAO.timKiemTheoTen( keyword.trim());
            


        // Set attributes để truyền sang JSP
        request.setAttribute("listSanPham", danhSachSanPham);
       
        request.setAttribute("currentKeyword", keyword.trim());
        // Forward đến trang JSP
        request.getRequestDispatcher("timkiem.jsp").forward(request, response);
    }

   
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}