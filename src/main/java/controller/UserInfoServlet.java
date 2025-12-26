package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.google.gson.Gson;

import DAO.UserDAO;
import model.User;

@WebServlet("/UserInfoServlet")
public class UserInfoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();
    private Gson gson = new Gson();

    //lấy thông tin người dùng
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession(false);
        User loggedInUser = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

        if (loggedInUser == null) {
            out.print("{\"status\": \"not_logged_in\"}");
            out.flush();
            return;
        }

        String action = request.getParameter("action");

        if ("getInfo".equals(action)) {
            // Lấy thông tin đầy đủ từ database
            User fullUser = userDAO.getUserFullInfo(loggedInUser.getEmail());
            if (fullUser != null) {
                out.print(gson.toJson(fullUser));
            } else {
                out.print("{\"status\": \"error\", \"message\": \"Không tìm thấy thông tin\"}");
            }
        } else if ("checkAddress".equals(action)) {
            // Kiểm tra địa chỉ
            boolean coDiaChi = userDAO.kiemTraDiaChi(loggedInUser.getEmail());
            out.print("{\"status\": \"success\", \"hasDiaChi\": " + coDiaChi + "}");
        }

        out.flush();
    }

    //cập nhật thông tin người dùng
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession(false);
        User loggedInUser = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

        if (loggedInUser == null) {
            out.print("{\"status\": \"not_logged_in\"}");
            out.flush();
            return;
        }

        String action = request.getParameter("action");

        if ("updateInfo".equals(action)) {
            try {
                String name = request.getParameter("name");
                String ngaySinhStr = request.getParameter("ngaySinh");
                String gioiTinh = request.getParameter("gioiTinh");
                String diaChi = request.getParameter("diaChi");
                String soDienThoai = request.getParameter("soDienThoai");

                User user = new User();
                user.setEmail(loggedInUser.getEmail());
                user.setName(name);
                
                if (ngaySinhStr != null && !ngaySinhStr.trim().isEmpty()) {
                    user.setNgaySinh(Date.valueOf(ngaySinhStr));
                }
                
                user.setGioiTinh(gioiTinh);
                user.setDiaChi(diaChi);
                user.setSoDienThoai(soDienThoai);

                boolean success = userDAO.updateUserInfo(user);

                if (success) {
                    // Cập nhật session
                    User updatedUser = userDAO.getUserFullInfo(loggedInUser.getEmail());
                    session.setAttribute("loggedInUser", updatedUser);
                    session.setAttribute("user", updatedUser);
                    session.setAttribute("userName", updatedUser.getName());

                    out.print("{\"status\": \"success\", \"message\": \"Cập nhật thông tin thành công!\"}");
                } else {
                    out.print("{\"status\": \"error\", \"message\": \"Không thể cập nhật thông tin\"}");
                }
            } catch (Exception e) {
                e.printStackTrace();
                out.print("{\"status\": \"error\", \"message\": \"Lỗi: " + e.getMessage() + "\"}");
            }
        } else if ("updateAvatar".equals(action)) {
          
            String avatarUrl = request.getParameter("avatarUrl");
            boolean success = userDAO.updateAvatar(loggedInUser.getEmail(), avatarUrl);
            
            if (success) {
                User updatedUser = userDAO.getUserFullInfo(loggedInUser.getEmail());
                session.setAttribute("loggedInUser", updatedUser);
                out.print("{\"status\": \"success\", \"message\": \"Cập nhật avatar thành công!\"}");
            } else {
                out.print("{\"status\": \"error\", \"message\": \"Không thể cập nhật avatar\"}");
            }
        }

        out.flush();
    }
}