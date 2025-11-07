package edu.mp.wiki.controller;

import edu.mp.wiki.dao.ArticleDAO;
import edu.mp.wiki.dao.CategoryDAO;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Admin Dashboard Servlet
 * Main admin page showing overview and quick links
 */
public class AdminDashboardServlet extends HttpServlet {
    
    private ArticleDAO articleDAO;
    private CategoryDAO categoryDAO;
    
    @Override
    public void init() throws ServletException {
        articleDAO = new ArticleDAO();
        categoryDAO = new CategoryDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in and is admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("isLoggedIn") == null || 
            !(Boolean.TRUE.equals(session.getAttribute("isAdmin")))) {
            
            request.setAttribute("errorMessage", "Access denied. Admin login required.");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        try {
            // Get statistics for dashboard
            int totalArticles = articleDAO.getAllArticles().size();
            int totalCategories = categoryDAO.getAllCategories().size();
            
            // Get recent articles (latest 5)
            request.setAttribute("recentArticles", articleDAO.getLatestArticles(5));
            request.setAttribute("totalArticles", totalArticles);
            request.setAttribute("totalCategories", totalCategories);
            request.setAttribute("pageTitle", "Admin Dashboard");
            
            RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-dashboard.jsp");
            dispatcher.forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}