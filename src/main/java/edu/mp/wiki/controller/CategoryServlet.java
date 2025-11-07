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
 * CategoryServlet handles category-related operations
 * Displays all categories and articles within specific categories
 */
public class CategoryServlet extends HttpServlet {
    private CategoryDAO categoryDAO = new CategoryDAO();
    private ArticleDAO articleDAO = new ArticleDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String categoryIdParam = request.getParameter("id");
        
        // Handle viewing articles in a specific category
        if ("view".equals(action) && categoryIdParam != null) {
            try {
                int categoryId = Integer.parseInt(categoryIdParam);
                Category category = categoryDAO.getCategoryById(categoryId);
                List<Article> articles = articleDAO.getArticlesByCategory(categoryId);
                
                if (category != null) {
                    request.setAttribute("category", category);
                    request.setAttribute("articles", articles);
                    request.getRequestDispatcher("/category-articles.jsp").forward(request, response);
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Category not found");
                }
                return;
            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid category ID");
                return;
            }
        }
        
        // Default: show all categories
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);
        request.getRequestDispatcher("/categories.jsp").forward(request, response);
    }
}