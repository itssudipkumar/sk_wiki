package edu.mp.wiki.controller;

import edu.mp.wiki.dao.ArticleDAO;
import edu.mp.wiki.dao.CategoryDAO;
import edu.mp.wiki.model.Article;
import edu.mp.wiki.model.Category;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * WikiHomeServlet handles the main wiki home page and navigation
 * Displays the latest articles, handles navigation to different sections
 */
public class WikiHomeServlet extends HttpServlet {
    private ArticleDAO articleDAO = new ArticleDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get the latest 3 articles for the home page
        List<Article> latestArticles = articleDAO.getLatestArticles();
        
        // Set articles as request attribute
        request.setAttribute("latestArticles", latestArticles);
        
        // Forward to the home page JSP
        request.getRequestDispatcher("/home.jsp").forward(request, response);
    }
}