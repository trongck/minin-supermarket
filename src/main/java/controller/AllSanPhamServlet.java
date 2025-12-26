package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import DAO.AllSanPhamDAO;
import model.SanPham;


@WebServlet("/tatcasanpham")
public class AllSanPhamServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private AllSanPhamDAO allsp;
	
    public AllSanPhamServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

    public void init() {
        allsp = new AllSanPhamDAO();
    }
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		        response.setContentType("text/html;charset=UTF-8");
		        request.setCharacterEncoding("UTF-8");

		        List<SanPham> listSanPham = allsp.getAllProducts();
		        request.setAttribute("listSanPham", listSanPham); 

		        RequestDispatcher dispatcher = request.getRequestDispatcher("/product/allsanpham/allsanpham.jsp");
		        dispatcher.forward(request, response);
		    
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}
	
}
