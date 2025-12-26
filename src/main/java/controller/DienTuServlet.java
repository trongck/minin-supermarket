package controller;

import DAO.DienTuDAO;
import model.SanPham;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/dientu") 
public class DienTuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DienTuDAO dienTuDAO;

    @Override
    public void init() {
        dienTuDAO = new DienTuDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        // Lấy danh sách sản phẩm từ DAO
        List<SanPham> listSanPham = dienTuDAO.getDienTuProducts();

       
        request.setAttribute("listSanPham", listSanPham); 

        // Forward đến file JSP
        RequestDispatcher dispatcher = request.getRequestDispatcher("/product/dientu/dientu.jsp");
        dispatcher.forward(request, response);
    }
}