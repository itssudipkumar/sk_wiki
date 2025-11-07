package edu.mp.wiki.controller;

import edu.mp.wiki.dao.ArticleDAO;
import edu.mp.wiki.dao.CommentDAO;
import edu.mp.wiki.model.Article;
import edu.mp.wiki.model.Comment;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * ArticleServlet handles article-related operations
 * Displays all articles, individual articles, and search functionality
 */
public class ArticleServlet extends HttpServlet {
    private ArticleDAO articleDAO = new ArticleDAO();
    private CommentDAO commentDAO = new CommentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String searchTerm = request.getParameter("search");
        String articleIdParam = request.getParameter("id");
        
        // Handle search functionality
        if (searchTerm != null && !searchTerm.trim().isEmpty()) {
            List<Article> searchResults = articleDAO.searchArticles(searchTerm.trim());
            request.setAttribute("articles", searchResults);
            request.setAttribute("searchTerm", searchTerm);
            request.setAttribute("isSearchResult", true);
            request.getRequestDispatcher("/articles.jsp").forward(request, response);
            return;
        }
        
        // Handle individual article view
        if ("view".equals(action) && articleIdParam != null) {
            try {
                int articleId = Integer.parseInt(articleIdParam);
                Article article = articleDAO.getArticleById(articleId);
                
                if (article != null) {
                    // Load comments for the article
                    List<Comment> comments = commentDAO.getCommentsByArticleId(articleId);
                    
                    request.setAttribute("article", article);
                    request.setAttribute("comments", comments);
                    request.getRequestDispatcher("/article-view.jsp").forward(request, response);
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Article not found");
                }
                return;
            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid article ID");
                return;
            }
        }
        
        // Default: show all articles
        List<Article> articles = articleDAO.getAllArticles();
        request.setAttribute("articles", articles);
        request.getRequestDispatcher("/articles.jsp").forward(request, response);
    }
}