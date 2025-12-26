package controller;

import DAO.PhuKienThoiTrangDAO;
import model.SanPham;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/phukienthoitrang") 
public class PhuKienThoiTrangServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private PhuKienThoiTrangDAO phuKienThoiTrangDAO;

    @Override
    public void init() {
        phuKienThoiTrangDAO = new PhuKienThoiTrangDAO();
    }

    public PhuKienThoiTrangServlet() {
        super();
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

        // Lấy danh sách phụ kiện thời trang từ DAO
        List<SanPham> listSanPham = phuKienThoiTrangDAO.getPhuKienThoiTrang();

        request.setAttribute("listSanPham", listSanPham); 

        // Chuyển hướng (forward) đến trang JSP
        RequestDispatcher dispatcher = request.getRequestDispatcher("/product/phukienthoitrang/phukienthoitrang.jsp");
        try {
            dispatcher.forward(request, response);
        } catch (ServletException | IOException e) {
             System.err.println("Lỗi khi chuyển tiếp đến JSP: " + e.getMessage());
             e.printStackTrace();
             response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi khi tải trang sản phẩm.");
        }
    }
}