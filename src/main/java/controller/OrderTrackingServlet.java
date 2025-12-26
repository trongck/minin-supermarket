package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.google.gson.Gson;

import DAO.HoaDonDAO;
import model.HoaDon;
import model.User;

@WebServlet("/OrderTrackingServlet")
public class OrderTrackingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private HoaDonDAO hoaDonDAO = new HoaDonDAO();
    private Gson gson = new Gson();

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

        try {
            List<HoaDon> orders = hoaDonDAO.getDanhSachHoaDon(loggedInUser.getEmail());
            String json = gson.toJson(orders);
            out.print("{\"status\": \"success\", \"orders\": " + json + "}");
        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"status\": \"error\", \"message\": \"" + e.getMessage() + "\"}");
        }

        out.flush();
    }
}