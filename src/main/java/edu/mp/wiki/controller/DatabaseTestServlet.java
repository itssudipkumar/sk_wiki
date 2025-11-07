package edu.mp.wiki.controller;

import edu.mp.wiki.dao.ArticleDAO;
import edu.mp.wiki.dao.CategoryDAO;
import edu.mp.wiki.model.DBUtil;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;

/**
 * Database Test Servlet
 * Tests database connectivity and displays setup status
 */
public class DatabaseTestServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        boolean connectionSuccess = false;
        String connectionMessage = "";
        int articleCount = 0;
        int categoryCount = 0;
        
        try {
            // Test database connection
            Connection conn = DBUtil.getConnection();
            if (conn != null && !conn.isClosed()) {
                connectionSuccess = true;
                connectionMessage = "✅ Database connection successful";
                conn.close();
                
                // Test DAO operations
                ArticleDAO articleDAO = new ArticleDAO();
                CategoryDAO categoryDAO = new CategoryDAO();
                
                articleCount = articleDAO.getAllArticles().size();
                categoryCount = categoryDAO.getAllCategories().size();
                
            } else {
                connectionMessage = "❌ Failed to establish database connection";
            }
        } catch (Exception e) {
            connectionMessage = "❌ Database connection error: " + e.getMessage();
        }
        
        request.setAttribute("connectionSuccess", connectionSuccess);
        request.setAttribute("connectionMessage", connectionMessage);
        request.setAttribute("articleCount", articleCount);
        request.setAttribute("categoryCount", categoryCount);
        request.setAttribute("pageTitle", "Database Test");
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-db-test.jsp");
        dispatcher.forward(request, response);
    }
}