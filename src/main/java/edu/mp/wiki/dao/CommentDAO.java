package edu.mp.wiki.dao;

import edu.mp.wiki.model.Comment;
import edu.mp.wiki.model.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object for Comment operations
 * Handles database interactions for comment-related functionality
 */
public class CommentDAO {
    
    /**
     * Get all comments for a specific article
     * @param articleId The ID of the article
     * @return List of comments for the article, ordered by creation date
     */
    public List<Comment> getCommentsByArticleId(int articleId) {
        List<Comment> comments = new ArrayList<>();
        String sql = "SELECT comment_id, article_id, commenter_name, comment_text, created_date " +
                     "FROM comments WHERE article_id = ? ORDER BY created_date ASC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, articleId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Comment comment = new Comment(
                        rs.getInt("comment_id"),
                        rs.getInt("article_id"),
                        rs.getString("commenter_name"),
                        rs.getString("comment_text"),
                        rs.getTimestamp("created_date")
                    );
                    comments.add(comment);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return comments;
    }
    
    /**
     * Add a new comment to an article
     * @param comment The comment to add
     * @return true if successful, false otherwise
     */
    public boolean addComment(Comment comment) {
        String sql = "INSERT INTO comments (article_id, commenter_name, comment_text) VALUES (?, ?, ?)";
        
        System.out.println("CommentDAO: Attempting to add comment for article " + comment.getArticleId());
        System.out.println("CommentDAO: SQL: " + sql);
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            System.out.println("CommentDAO: Database connection successful");
            
            stmt.setInt(1, comment.getArticleId());
            stmt.setString(2, comment.getCommenterName());
            stmt.setString(3, comment.getCommentText());
            
            System.out.println("CommentDAO: Parameters set - articleId=" + comment.getArticleId() + 
                              ", commenterName=" + comment.getCommenterName() + 
                              ", commentText=" + comment.getCommentText());
            
            int result = stmt.executeUpdate();
            System.out.println("CommentDAO: Update result: " + result);
            
            boolean success = result > 0;
            System.out.println("CommentDAO: Operation " + (success ? "successful" : "failed"));
            
            return success;
        } catch (Exception e) {
            System.out.println("CommentDAO: Error adding comment: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Delete a comment by ID
     * @param commentId The ID of the comment to delete
     * @return true if successful, false otherwise
     */
    public boolean deleteComment(int commentId) {
        String sql = "DELETE FROM comments WHERE comment_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, commentId);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Get comment count for an article
     * @param articleId The ID of the article
     * @return Number of comments for the article
     */
    public int getCommentCount(int articleId) {
        String sql = "SELECT COUNT(*) FROM comments WHERE article_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, articleId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * Check if a user owns a comment
     * @param commentId The ID of the comment
     * @param username The username to check
     * @return true if the user owns the comment, false otherwise
     */
    public boolean isCommentOwner(int commentId, String username) {
        String sql = "SELECT COUNT(*) FROM comments WHERE comment_id = ? AND commenter_name = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, commentId);
            stmt.setString(2, username);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}