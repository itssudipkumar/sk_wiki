package edu.mp.wiki.model;

import java.sql.Timestamp;

/**
 * Comment model representing user comments on articles
 */
public class Comment {
    private int commentId;
    private int articleId;
    private String commenterName;
    private String commentText;
    private Timestamp createdDate;
    
    // Default constructor
    public Comment() {}
    
    // Constructor with all fields
    public Comment(int commentId, int articleId, String commenterName, String commentText, Timestamp createdDate) {
        this.commentId = commentId;
        this.articleId = articleId;
        this.commenterName = commenterName;
        this.commentText = commentText;
        this.createdDate = createdDate;
    }
    
    // Constructor without commentId (for new comments)
    public Comment(int articleId, String commenterName, String commentText) {
        this.articleId = articleId;
        this.commenterName = commenterName;
        this.commentText = commentText;
    }
    
    // Getters and Setters
    public int getCommentId() {
        return commentId;
    }
    
    public void setCommentId(int commentId) {
        this.commentId = commentId;
    }
    
    public int getArticleId() {
        return articleId;
    }
    
    public void setArticleId(int articleId) {
        this.articleId = articleId;
    }
    
    public String getCommenterName() {
        return commenterName;
    }
    
    public void setCommenterName(String commenterName) {
        this.commenterName = commenterName;
    }
    
    public String getCommentText() {
        return commentText;
    }
    
    public void setCommentText(String commentText) {
        this.commentText = commentText;
    }
    
    public Timestamp getCreatedDate() {
        return createdDate;
    }
    
    public void setCreatedDate(Timestamp createdDate) {
        this.createdDate = createdDate;
    }
    
    @Override
    public String toString() {
        return "Comment{" +
                "commentId=" + commentId +
                ", articleId=" + articleId +
                ", commenterName='" + commenterName + '\'' +
                ", commentText='" + commentText + '\'' +
                ", createdDate=" + createdDate +
                '}';
    }
}