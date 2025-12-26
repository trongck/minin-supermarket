package controller;

import DAO.SanPhamPhoBienDAO; 
import model.SanPham;
import com.google.gson.Gson; 

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/productDetail") 
public class ProductDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private SanPhamPhoBienDAO sanPhamDAO;
    private Gson gson = new Gson(); 

    @Override
    public void init() {
        sanPhamDAO = new SanPhamPhoBienDAO(); 
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        String maSP = request.getParameter("maSP"); 

        if (maSP == null || maSP.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST); 
            out.print("{\"error\": \"Mã sản phẩm không hợp lệ.\"}");
            out.flush();
            return;
        }

        try {
            //  Gọi phương thức DAO để lấy chi tiết sản phẩm 
            SanPham sanPham = sanPhamDAO.getSanPhamChiTietByMaSP(maSP);

            if (sanPham != null) {
                // Chuyển đối tượng SanPham thành chuỗi JSON
                String sanPhamJsonString = this.gson.toJson(sanPham);
                response.setStatus(HttpServletResponse.SC_OK); 
                out.print(sanPhamJsonString);
            } else {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND); 
                out.print("{\"error\": \"Không tìm thấy sản phẩm với mã: " + maSP + "\"}");
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR); 
            out.print("{\"error\": \"Lỗi máy chủ khi lấy chi tiết sản phẩm.\"}");
            e.printStackTrace(); 
        } finally {
            out.flush();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       
        doGet(req, resp);
    }
}