package edu.mp.wiki.controller;

import edu.mp.wiki.dao.CommentDAO;
import edu.mp.wiki.model.Comment;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * CommentServlet handles comment operations for articles
 */
public class CommentServlet extends HttpServlet {
    private CommentDAO commentDAO = new CommentDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            addComment(request, response);
        } else if ("delete".equals(action)) {
            deleteComment(request, response);
        }
    }
    
    private void addComment(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("CommentServlet: addComment method called");
        
        String articleIdParam = request.getParameter("articleId");
        String commentText = request.getParameter("commentText");
        String commenterName = request.getParameter("commenterName");
        
        System.out.println("CommentServlet: articleId=" + articleIdParam);
        System.out.println("CommentServlet: commentText=" + commentText);
        System.out.println("CommentServlet: commenterName=" + commenterName);
        
        // Get username from session if logged in
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("isLoggedIn") != null && 
            (Boolean) session.getAttribute("isLoggedIn")) {
            commenterName = (String) session.getAttribute("username");
            System.out.println("CommentServlet: Using session username=" + commenterName);
        }
        
        // Validate inputs
        if (articleIdParam == null || commentText == null || commentText.trim().isEmpty() ||
            commenterName == null || commenterName.trim().isEmpty()) {
            System.out.println("CommentServlet: Validation failed - redirecting with error");
            response.sendRedirect(request.getContextPath() + "/articles?action=view&id=" + articleIdParam + "&error=invalid_comment");
            return;
        }
        
        try {
            int articleId = Integer.parseInt(articleIdParam);
            
            Comment comment = new Comment(articleId, commenterName.trim(), commentText.trim());
            
            System.out.println("CommentServlet: Attempting to add comment for article " + articleId);
            
            if (commentDAO.addComment(comment)) {
                System.out.println("CommentServlet: Comment added successfully");
                response.sendRedirect(request.getContextPath() + "/articles?action=view&id=" + articleId + "&success=comment_added");
            } else {
                System.out.println("CommentServlet: Failed to add comment");
                response.sendRedirect(request.getContextPath() + "/articles?action=view&id=" + articleId + "&error=comment_failed");
            }
        } catch (NumberFormatException e) {
            System.out.println("CommentServlet: Invalid article ID format: " + e.getMessage());
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid article ID");
        } catch (Exception e) {
            System.out.println("CommentServlet: Unexpected error: " + e.getMessage());
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Server error");
        }
    }
    
    private void deleteComment(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("isLoggedIn") == null || 
            !(Boolean) session.getAttribute("isLoggedIn")) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String commentIdParam = request.getParameter("commentId");
        String articleIdParam = request.getParameter("articleId");
        String username = (String) session.getAttribute("username");
        boolean isAdmin = session.getAttribute("isAdmin") != null && (Boolean) session.getAttribute("isAdmin");
        
        if (commentIdParam == null || articleIdParam == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing parameters");
            return;
        }
        
        try {
            int commentId = Integer.parseInt(commentIdParam);
            int articleId = Integer.parseInt(articleIdParam);
            
            // Check if user owns the comment or is admin
            if (isAdmin || commentDAO.isCommentOwner(commentId, username)) {
                if (commentDAO.deleteComment(commentId)) {
                    response.sendRedirect(request.getContextPath() + "/articles?action=view&id=" + articleId + "&success=comment_deleted");
                } else {
                    response.sendRedirect(request.getContextPath() + "/articles?action=view&id=" + articleId + "&error=delete_failed");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/articles?action=view&id=" + articleId + "&error=unauthorized");
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid ID format");
        }
    }
}