package edu.mp.wiki.controller;

import edu.mp.wiki.dao.ArticleDAO;
import edu.mp.wiki.dao.CategoryDAO;
import edu.mp.wiki.model.Article;
import edu.mp.wiki.model.Category;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * UserArticleServlet handles article CRUD operations for logged-in users
 */
public class UserArticleServlet extends HttpServlet {
    private ArticleDAO articleDAO = new ArticleDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("isLoggedIn") == null || 
            !(Boolean) session.getAttribute("isLoggedIn")) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        String username = (String) session.getAttribute("username");
        
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "list":
                listUserArticles(request, response, username);
                break;
            case "view":
                viewArticle(request, response);
                break;
            case "new":
                showArticleForm(request, response, null);
                break;
            case "edit":
                editArticle(request, response);
                break;
            case "delete":
                deleteArticle(request, response, username);
                break;
            default:
                listUserArticles(request, response, username);
                break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("isLoggedIn") == null || 
            !(Boolean) session.getAttribute("isLoggedIn")) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        String username = (String) session.getAttribute("username");
        
        if ("save".equals(action)) {
            saveArticle(request, response, username);
        } else if ("update".equals(action)) {
            updateArticle(request, response, username);
        }
    }
    
    private void listUserArticles(HttpServletRequest request, HttpServletResponse response, String username) 
            throws ServletException, IOException {
        // Get only articles by the current user
        List<Article> articles = articleDAO.getArticlesByAuthor(username);
        request.setAttribute("articles", articles);
        request.setAttribute("currentUser", username);
        request.getRequestDispatcher("/user-articles.jsp").forward(request, response);
    }
    
    private void viewArticle(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam != null) {
            try {
                int articleId = Integer.parseInt(idParam);
                Article article = articleDAO.getArticleById(articleId);
                if (article != null) {
                    request.setAttribute("article", article);
                    request.getRequestDispatcher("/article-view.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                // Invalid ID format
            }
        }
        response.sendError(HttpServletResponse.SC_NOT_FOUND, "Article not found");
    }
    
    private void showArticleForm(HttpServletRequest request, HttpServletResponse response, Article article) 
            throws ServletException, IOException {
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);
        if (article != null) {
            request.setAttribute("article", article);
        }
        request.getRequestDispatcher("/user-article-form.jsp").forward(request, response);
    }
    
    private void editArticle(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String username = (String) session.getAttribute("username");
        boolean isAdmin = session.getAttribute("isAdmin") != null && (Boolean) session.getAttribute("isAdmin");
        
        String idParam = request.getParameter("id");
        if (idParam != null) {
            try {
                int articleId = Integer.parseInt(idParam);
                Article article = articleDAO.getArticleById(articleId);
                
                if (article != null) {
                    // Check if user owns this article or is admin
                    if (isAdmin || articleDAO.isArticleOwner(articleId, username)) {
                        showArticleForm(request, response, article);
                        return;
                    } else {
                        // User doesn't own this article and is not admin
                        request.setAttribute("errorMessage", "You can only edit articles that you created.");
                        response.sendRedirect(request.getContextPath() + "/user/articles?action=list");
                        return;
                    }
                }
            } catch (NumberFormatException e) {
                // Invalid ID format
            }
        }
        response.sendError(HttpServletResponse.SC_NOT_FOUND, "Article not found");
    }
    
    private void saveArticle(HttpServletRequest request, HttpServletResponse response, String username) 
            throws ServletException, IOException {
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String summary = request.getParameter("summary");
        String categoryIdParam = request.getParameter("categoryId");
        String keywords = request.getParameter("keywords");
        
        // Validate required fields
        if (title == null || title.trim().isEmpty() ||
            content == null || content.trim().isEmpty() ||
            categoryIdParam == null || categoryIdParam.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Title, content, and category are required.");
            showArticleForm(request, response, null);
            return;
        }
        
        try {
            int categoryId = Integer.parseInt(categoryIdParam);
            
            Article article = new Article();
            article.setTitle(title.trim());
            article.setContent(content.trim());
            article.setSummary(summary != null ? summary.trim() : "");
            article.setCategoryId(categoryId);
            article.setKeywords(keywords != null ? keywords.trim() : "");
            article.setAuthor(username);
            
            if (articleDAO.addArticle(article)) {
                request.setAttribute("successMessage", "Article created successfully!");
                response.sendRedirect(request.getContextPath() + "/user/articles?action=list");
            } else {
                request.setAttribute("errorMessage", "Failed to create article. Please try again.");
                showArticleForm(request, response, article);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid category selected.");
            showArticleForm(request, response, null);
        }
    }
    
    private void updateArticle(HttpServletRequest request, HttpServletResponse response, String username) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        boolean isAdmin = session.getAttribute("isAdmin") != null && (Boolean) session.getAttribute("isAdmin");
        
        String idParam = request.getParameter("id");
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String summary = request.getParameter("summary");
        String categoryIdParam = request.getParameter("categoryId");
        String keywords = request.getParameter("keywords");
        
        if (idParam == null || title == null || title.trim().isEmpty() ||
            content == null || content.trim().isEmpty() ||
            categoryIdParam == null || categoryIdParam.trim().isEmpty()) {
            request.setAttribute("errorMessage", "All required fields must be filled.");
            response.sendRedirect(request.getContextPath() + "/user/articles?action=list");
            return;
        }
        
        try {
            int articleId = Integer.parseInt(idParam);
            int categoryId = Integer.parseInt(categoryIdParam);
            
            // Check if user owns this article or is admin
            if (!isAdmin && !articleDAO.isArticleOwner(articleId, username)) {
                request.setAttribute("errorMessage", "You can only edit articles that you created.");
                response.sendRedirect(request.getContextPath() + "/user/articles?action=list");
                return;
            }
            
            Article article = new Article();
            article.setArticleId(articleId);
            article.setTitle(title.trim());
            article.setContent(content.trim());
            article.setSummary(summary != null ? summary.trim() : "");
            article.setCategoryId(categoryId);
            article.setKeywords(keywords != null ? keywords.trim() : "");
            article.setAuthor(username);
            
            if (articleDAO.updateArticle(article)) {
                request.setAttribute("successMessage", "Article updated successfully!");
                response.sendRedirect(request.getContextPath() + "/user/articles?action=list");
            } else {
                request.setAttribute("errorMessage", "Failed to update article. Please try again.");
                response.sendRedirect(request.getContextPath() + "/user/articles?action=edit&id=" + articleId);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid article ID or category.");
            response.sendRedirect(request.getContextPath() + "/user/articles?action=list");
        }
    }
    
    private void deleteArticle(HttpServletRequest request, HttpServletResponse response, String username) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        boolean isAdmin = session.getAttribute("isAdmin") != null && (Boolean) session.getAttribute("isAdmin");
        
        String idParam = request.getParameter("id");
        if (idParam != null) {
            try {
                int articleId = Integer.parseInt(idParam);
                
                // Check if user owns this article or is admin
                if (isAdmin || articleDAO.isArticleOwner(articleId, username)) {
                    if (articleDAO.deleteArticle(articleId)) {
                        request.setAttribute("successMessage", "Article deleted successfully!");
                    } else {
                        request.setAttribute("errorMessage", "Failed to delete article.");
                    }
                } else {
                    request.setAttribute("errorMessage", "You can only delete articles that you created.");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Invalid article ID.");
            }
        }
        response.sendRedirect(request.getContextPath() + "/user/articles?action=list");
    }
}