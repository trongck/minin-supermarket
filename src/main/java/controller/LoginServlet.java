package controller; 

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession; 
import DAO.UserDAO; 
import model.User; 

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    public LoginServlet() {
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
        response.setContentType("application/json;charset=UTF-8");

        String email = request.getParameter("loginEmail");
        String password = request.getParameter("loginPassword");

        String errorMessage = null;

        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            errorMessage = "Vui lòng nhập đầy đủ Email và Mật khẩu.";
        } else {
            User user = userDAO.validateLogin(email, password);

            if (user != null) {
                // Login successful
                HttpSession session = request.getSession();
                session.setAttribute("loggedInUser", user);
                session.setAttribute("user", user);          
               
                session.setAttribute("userName", user.getName());
                session.setAttribute("userEmail", user.getEmail());
                System.out.println("Session created for user: " + user.getEmail());
                
                // Gửi success message qua AJAX response
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": true, \"message\": \"Đăng nhập thành công!\"}");
                return;

            } else {
                errorMessage = "Email hoặc Mật khẩu không đúng.";
                System.out.println("Login failed attempt for email: " + email);
            }
        }

        // Gửi error thông qua JSON response
        if (errorMessage != null) {
            response.setContentType("application/json");
            response.getWriter().write("{\"success\": false, \"message\": \"" + errorMessage + "\"}");
        }
    }
}