package edu.mp.wiki.controller;

import edu.mp.wiki.dao.UserDAO;
import edu.mp.wiki.model.User;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to login page for GET requests
        RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
        rd.forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String submitType = request.getParameter("submitType");

        // Handle registration
        if ("Register".equals(submitType)) {
            response.sendRedirect(request.getContextPath() + "/register");
            return;
        }

        // Handle login
        User user = new User(username, password);
        if (userDAO.validate(user)) {
            // Create session
            HttpSession session = request.getSession(true);
            session.setAttribute("username", username);
            session.setAttribute("isLoggedIn", true);
            
            // Check if user is admin (you can modify this logic based on your admin user setup)
            boolean isAdmin = userDAO.isAdmin(username);
            session.setAttribute("isAdmin", isAdmin);
            
            // Redirect based on user type
            if (isAdmin) {
                response.sendRedirect(request.getContextPath() + "/admin");
            } else {
                response.sendRedirect(request.getContextPath() + "/home");
            }
        } else {
            request.setAttribute("errorMessage", "Invalid username or password. Please try again.");
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
        }
    }
}