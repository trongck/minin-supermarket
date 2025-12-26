package controller;

import DAO.MiPhamDAO;
import model.SanPham;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/mipham") 
public class MiPhamServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MiPhamDAO miPhamDAO;

    @Override
    public void init() {
        miPhamDAO = new MiPhamDAO();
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

        List<SanPham> listSanPham = miPhamDAO.getMiPhamProducts();
        request.setAttribute("listSanPham", listSanPham); 

        RequestDispatcher dispatcher = request.getRequestDispatcher("/product/mipham/mipham.jsp");
        dispatcher.forward(request, response);
    }
}