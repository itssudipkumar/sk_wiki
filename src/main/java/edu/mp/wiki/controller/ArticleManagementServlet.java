package edu.mp.wiki.controller;

import edu.mp.wiki.dao.ArticleDAO;
import edu.mp.wiki.dao.CategoryDAO;
import edu.mp.wiki.model.Article;
import edu.mp.wiki.model.Category;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * Servlet for managing articles (CRUD operations)
 * Handles create, read, update, and delete operations for articles
 */
public class ArticleManagementServlet extends HttpServlet {
    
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
        
        String action = request.getParameter("action");
        if (action == null) action = "list";
        
        try {
            switch (action) {
                case "list":
                    listArticles(request, response);
                    break;
                case "new":
                    showNewForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "view":
                    viewArticle(request, response);
                    break;
                case "delete":
                    deleteArticle(request, response);
                    break;
                default:
                    listArticles(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        if (action == null) action = "";
        
        try {
            switch (action) {
                case "create":
                    createArticle(request, response);
                    break;
                case "update":
                    updateArticle(request, response);
                    break;
                default:
                    listArticles(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    /**
     * List all articles with management options
     */
    private void listArticles(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Article> articles = articleDAO.getAllArticles();
        List<Category> categories = categoryDAO.getAllCategories();
        
        request.setAttribute("articles", articles);
        request.setAttribute("categories", categories);
        request.setAttribute("pageTitle", "Article Management");
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-articles.jsp");
        dispatcher.forward(request, response);
    }
    
    /**
     * Show form for creating new article
     */
    private void showNewForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);
        request.setAttribute("pageTitle", "Create New Article");
        request.setAttribute("isEdit", false);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-article-form.jsp");
        dispatcher.forward(request, response);
    }
    
    /**
     * Show form for editing existing article
     */
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int articleId = Integer.parseInt(request.getParameter("id"));
        Article article = articleDAO.getArticleById(articleId);
        
        if (article == null) {
            request.setAttribute("errorMessage", "Article not found.");
            listArticles(request, response);
            return;
        }
        
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("article", article);
        request.setAttribute("categories", categories);
        request.setAttribute("pageTitle", "Edit Article");
        request.setAttribute("isEdit", true);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-article-form.jsp");
        dispatcher.forward(request, response);
    }
    
    /**
     * View single article details for admin
     */
    private void viewArticle(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int articleId = Integer.parseInt(request.getParameter("id"));
        Article article = articleDAO.getArticleById(articleId);
        
        if (article == null) {
            request.setAttribute("errorMessage", "Article not found.");
            listArticles(request, response);
            return;
        }
        
        request.setAttribute("article", article);
        request.setAttribute("pageTitle", "View Article");
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-article-view.jsp");
        dispatcher.forward(request, response);
    }
    
    /**
     * Create new article
     */
    private void createArticle(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String summary = request.getParameter("summary");
        String categoryIdStr = request.getParameter("categoryId");
        String keywords = request.getParameter("keywords");
        String author = request.getParameter("author");
        
        // Validation
        if (title == null || title.trim().isEmpty() || 
            content == null || content.trim().isEmpty() ||
            summary == null || summary.trim().isEmpty() ||
            categoryIdStr == null || categoryIdStr.trim().isEmpty() ||
            author == null || author.trim().isEmpty()) {
            
            request.setAttribute("errorMessage", "All fields are required.");
            showNewForm(request, response);
            return;
        }
        
        try {
            int categoryId = Integer.parseInt(categoryIdStr);
            
            // Verify category exists
            if (!categoryDAO.categoryExists(categoryId)) {
                request.setAttribute("errorMessage", "Selected category does not exist.");
                showNewForm(request, response);
                return;
            }
            
            Article article = new Article();
            article.setTitle(title.trim());
            article.setContent(content.trim());
            article.setSummary(summary.trim());
            article.setCategoryId(categoryId);
            article.setKeywords(keywords != null ? keywords.trim() : "");
            article.setAuthor(author.trim());
            
            boolean success = articleDAO.addArticle(article);
            
            if (success) {
                request.setAttribute("successMessage", "Article created successfully!");
                response.sendRedirect(request.getContextPath() + "/admin/articles");
                return;
            } else {
                request.setAttribute("errorMessage", "Failed to create article. Please try again.");
                showNewForm(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid category selection.");
            showNewForm(request, response);
        }
    }
    
    /**
     * Update existing article
     */
    private void updateArticle(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String articleIdStr = request.getParameter("articleId");
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String summary = request.getParameter("summary");
        String categoryIdStr = request.getParameter("categoryId");
        String keywords = request.getParameter("keywords");
        String author = request.getParameter("author");
        
        // Validation
        if (articleIdStr == null || articleIdStr.trim().isEmpty() ||
            title == null || title.trim().isEmpty() || 
            content == null || content.trim().isEmpty() ||
            summary == null || summary.trim().isEmpty() ||
            categoryIdStr == null || categoryIdStr.trim().isEmpty() ||
            author == null || author.trim().isEmpty()) {
            
            request.setAttribute("errorMessage", "All fields are required.");
            showEditForm(request, response);
            return;
        }
        
        try {
            int articleId = Integer.parseInt(articleIdStr);
            int categoryId = Integer.parseInt(categoryIdStr);
            
            // Verify article exists
            if (!articleDAO.articleExists(articleId)) {
                request.setAttribute("errorMessage", "Article not found.");
                listArticles(request, response);
                return;
            }
            
            // Verify category exists
            if (!categoryDAO.categoryExists(categoryId)) {
                request.setAttribute("errorMessage", "Selected category does not exist.");
                showEditForm(request, response);
                return;
            }
            
            Article article = new Article();
            article.setArticleId(articleId);
            article.setTitle(title.trim());
            article.setContent(content.trim());
            article.setSummary(summary.trim());
            article.setCategoryId(categoryId);
            article.setKeywords(keywords != null ? keywords.trim() : "");
            article.setAuthor(author.trim());
            
            boolean success = articleDAO.updateArticle(article);
            
            if (success) {
                request.setAttribute("successMessage", "Article updated successfully!");
                response.sendRedirect(request.getContextPath() + "/admin/articles");
                return;
            } else {
                request.setAttribute("errorMessage", "Failed to update article. Please try again.");
                showEditForm(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid article ID or category selection.");
            showEditForm(request, response);
        }
    }
    
    /**
     * Delete article
     */
    private void deleteArticle(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String articleIdStr = request.getParameter("id");
        
        if (articleIdStr == null || articleIdStr.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Article ID is required.");
            listArticles(request, response);
            return;
        }
        
        try {
            int articleId = Integer.parseInt(articleIdStr);
            
            // Verify article exists
            if (!articleDAO.articleExists(articleId)) {
                request.setAttribute("errorMessage", "Article not found.");
                listArticles(request, response);
                return;
            }
            
            boolean success = articleDAO.deleteArticle(articleId);
            
            if (success) {
                request.setAttribute("successMessage", "Article deleted successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to delete article. Please try again.");
            }
            
            response.sendRedirect(request.getContextPath() + "/admin/articles");
            
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid article ID.");
            listArticles(request, response);
        }
    }
}