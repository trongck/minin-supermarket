package controller;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/checkSession")
public class SessionCheckServlet extends HttpServlet {
  
	private static final long serialVersionUID = 6323046390188306547L;

	@Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        
        HttpSession session = request.getSession(false);
        
        if (session != null && session.getAttribute("userName") != null) {
            String userName = (String) session.getAttribute("userName");
            response.getWriter().write("{\"loggedIn\": true, \"userName\": \"" + userName + "\"}");
        } else {
            response.getWriter().write("{\"loggedIn\": false}");
        }
    }
}