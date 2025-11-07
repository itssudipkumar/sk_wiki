package edu.mp.wiki.model;

import java.sql.Timestamp;

/**
 * Article model class representing wiki articles
 * Each article belongs to a category and contains content, metadata, and keywords
 */
public class Article {
    private int articleId;
    private String title;
    private String content;
    private String summary; // Short description for listing pages
    private int categoryId;
    private String categoryName; // For display purposes
    private Timestamp createdDate;
    private String keywords; // Comma-separated keywords for search functionality
    private String author; // Username of the creator

    // Default constructor
    public Article() {}

    // Constructor for creating new articles
    public Article(String title, String content, String summary, int categoryId, String keywords, String author) {
        this.title = title;
        this.content = content;
        this.summary = summary;
        this.categoryId = categoryId;
        this.keywords = keywords;
        this.author = author;
    }

    // Full constructor
    public Article(int articleId, String title, String content, String summary, 
                   int categoryId, String categoryName, Timestamp createdDate, 
                   String keywords, String author) {
        this.articleId = articleId;
        this.title = title;
        this.content = content;
        this.summary = summary;
        this.categoryId = categoryId;
        this.categoryName = categoryName;
        this.createdDate = createdDate;
        this.keywords = keywords;
        this.author = author;
    }

    // Getters and setters
    public int getArticleId() {
        return articleId;
    }

    public void setArticleId(int articleId) {
        this.articleId = articleId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getSummary() {
        return summary;
    }

    public void setSummary(String summary) {
        this.summary = summary;
    }

    public int getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public Timestamp getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(Timestamp createdDate) {
        this.createdDate = createdDate;
    }

    public String getKeywords() {
        return keywords;
    }

    public void setKeywords(String keywords) {
        this.keywords = keywords;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    @Override
    public String toString() {
        return "Article{" +
                "articleId=" + articleId +
                ", title='" + title + '\'' +
                ", categoryId=" + categoryId +
                ", categoryName='" + categoryName + '\'' +
                ", createdDate=" + createdDate +
                ", author='" + author + '\'' +
                '}';
    }
}