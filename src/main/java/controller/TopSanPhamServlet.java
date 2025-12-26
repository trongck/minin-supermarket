package controller;

import DAO.TopSanPhamDAO;
import model.SanPham;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/sanphamhot")
public class TopSanPhamServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TopSanPhamDAO topSanPhamDAO;

    @Override
    public void init() {
        topSanPhamDAO = new TopSanPhamDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        try {
            // Lấy danh sách sản phẩm bán chạy từ DAO
            int limit = 50; 
            List<SanPham> listSanPham = topSanPhamDAO.getTopSanPham(limit);

            request.setAttribute("listSanPham", listSanPham);

            // Chuyển hướng (forward) đến trang JSP
            RequestDispatcher dispatcher = request.getRequestDispatcher("/product/sanphamhot/sanphamhot.jsp");
            dispatcher.forward(request, response);
            
        } catch (Exception e) {
             System.err.println("Lỗi nghiêm trọng trong TopSanPhamServlet: " + e.getMessage());
             e.printStackTrace();
             response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi khi tải trang sản phẩm.");
        }
    }
}