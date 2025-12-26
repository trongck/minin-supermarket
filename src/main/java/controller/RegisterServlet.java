package controller; // Changed package name

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import DAO.UserDAO;
import model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    public RegisterServlet() {
        super();
    }

     @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        doPost(request, response);
      
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        String name = request.getParameter("regName");
        String email = request.getParameter("regEmail");
        String password = request.getParameter("regPassword");
        String confirmPassword = request.getParameter("regConfirmPassword");
        //điều khoản
        String terms = request.getParameter("terms");

        String errorMessage = null;

        if (name == null || name.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            confirmPassword == null || confirmPassword.trim().isEmpty()) {
            errorMessage = "Vui lòng điền đầy đủ thông tin.";
        } else if (!password.equals(confirmPassword)) {
            errorMessage = "Mật khẩu xác nhận không khớp.";
        } else if (password.length() < 8) {
            errorMessage = "Mật khẩu phải có ít nhất 8 ký tự.";
        } else if (terms == null) {
            errorMessage = "Bạn phải đồng ý với điều khoản.";
        } else {
            User newUser = new User(email, password, name);
            boolean registered = userDAO.registerUser(newUser);

            if (registered) {
                response.getWriter().write("{\"success\": true, \"message\": \"Đăng ký thành công! Bạn có thể đăng nhập ngay bây giờ.\"}");
                System.out.println("Registration successful for: " + email);
                return;
            } else {
                errorMessage = "Email này đã được đăng ký. Vui lòng sử dụng email khác.";
            }
        }

        if (errorMessage != null) {
            response.getWriter().write("{\"success\": false, \"message\": \"" + errorMessage + "\"}");
        }
    }
}