package controller;

import DAO.FlashSaleDAO;
import model.SanPham;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;


@WebServlet("/flastsale")
public class FlashSaleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private FlashSaleDAO flashSaleDAO;

    @Override
    public void init() {
        flashSaleDAO = new FlashSaleDAO();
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
            int limit = 50; 
            List<SanPham> listSanPham = flashSaleDAO.getFlashSaleSanPham(limit);

           
            request.setAttribute("listSanPham", listSanPham);

            // Chuyển hướng (forward) đến trang JSP
            RequestDispatcher dispatcher = request.getRequestDispatcher("/product/flastsale/flastsale.jsp");
            dispatcher.forward(request, response);
            
        } catch (Exception e) {
             System.err.println("Lỗi nghiêm trọng trong FlashSaleServlet: " + e.getMessage());
             e.printStackTrace();
             response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi khi tải trang sản phẩm.");
        }
    }
}