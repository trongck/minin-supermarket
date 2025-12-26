package controller;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/products") 
public class ProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        //  Lấy tham số category từ URL
        String category = request.getParameter("category");
        String forwardUrl = ""; // URL để chuyển tiếp

        //  Mặc định, nếu không có category hiển thị tất cả sản phẩm 
        if (category == null) {
            category = "tatcasanpham";
        }

        // 3. Chọn URL để chuyển tiếp dựa trên category
        switch (category) {
        case "tatcasanpham":
            forwardUrl = "/tatcasanpham"; 
            break;    
        case "dientu":
                forwardUrl = "/dientu"; 
                break;
            case "mipham":
                forwardUrl = "/mipham"; 
                break;
            case "quanao":
                forwardUrl = "/quanao"; 
                break;
            case "dogiadung":
                forwardUrl = "/dogiadung"; 
                break;
            case "phukienthoitrang":
                forwardUrl = "/phukienthoitrang"; 
                break;
            case "hot":
                forwardUrl = "/sanphamhot"; 
                break;
            case "flastsale":
                forwardUrl = "/flastsale"; 
                break;
            case "timkiem":
                forwardUrl = "/timkiem"; 
                break;
            case "phobien":
            default:
              
                forwardUrl = "/sanphamphobien"; 
                break;
        }
        
        //  Chuyển tiếp (forward) yêu cầu đến Servlet tương ứng
        RequestDispatcher dispatcher = request.getRequestDispatcher(forwardUrl);
        dispatcher.forward(request, response);
    }
    
  
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}