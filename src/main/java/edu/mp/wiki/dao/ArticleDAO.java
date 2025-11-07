package edu.mp.wiki.dao;

import edu.mp.wiki.model.Article;
import edu.mp.wiki.model.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object for Article operations
 * Handles database interactions for article-related functionality
 */
public class ArticleDAO {
    
    /**
     * Get the latest 3 articles for the home page
     * @return List of the 3 most recent articles
     */
    public List<Article> getLatestArticles() {
        return getLatestArticles(3);
    }
    
    /**
     * Get the latest N articles
     * @param limit Number of articles to retrieve
     * @return List of recent articles
     */
    public List<Article> getLatestArticles(int limit) {
        List<Article> articles = new ArrayList<>();
        String sql = "SELECT a.article_id, a.title, a.content, a.summary, a.category_id, " +
                     "c.name as category_name, a.created_date, a.keywords, a.author " +
                     "FROM articles a " +
                     "JOIN categories c ON a.category_id = c.category_id " +
                     "ORDER BY a.created_date DESC LIMIT ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, limit);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Article article = new Article(
                        rs.getInt("article_id"),
                        rs.getString("title"),
                        rs.getString("content"),
                        rs.getString("summary"),
                        rs.getInt("category_id"),
                        rs.getString("category_name"),
                        rs.getTimestamp("created_date"),
                        rs.getString("keywords"),
                        rs.getString("author")
                    );
                    articles.add(article);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return articles;
    }
    
    /**
     * Get all articles
     * @return List of all articles
     */
    public List<Article> getAllArticles() {
        List<Article> articles = new ArrayList<>();
        String sql = "SELECT a.article_id, a.title, a.content, a.summary, a.category_id, " +
                     "c.name as category_name, a.created_date, a.keywords, a.author " +
                     "FROM articles a " +
                     "JOIN categories c ON a.category_id = c.category_id " +
                     "ORDER BY a.created_date DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Article article = new Article(
                    rs.getInt("article_id"),
                    rs.getString("title"),
                    rs.getString("content"),
                    rs.getString("summary"),
                    rs.getInt("category_id"),
                    rs.getString("category_name"),
                    rs.getTimestamp("created_date"),
                    rs.getString("keywords"),
                    rs.getString("author")
                );
                articles.add(article);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return articles;
    }
    
    /**
     * Get article by ID
     * @param articleId The ID of the article to retrieve
     * @return Article object or null if not found
     */
    public Article getArticleById(int articleId) {
        String sql = "SELECT a.article_id, a.title, a.content, a.summary, a.category_id, " +
                     "c.name as category_name, a.created_date, a.keywords, a.author " +
                     "FROM articles a " +
                     "JOIN categories c ON a.category_id = c.category_id " +
                     "WHERE a.article_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, articleId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new Article(
                        rs.getInt("article_id"),
                        rs.getString("title"),
                        rs.getString("content"),
                        rs.getString("summary"),
                        rs.getInt("category_id"),
                        rs.getString("category_name"),
                        rs.getTimestamp("created_date"),
                        rs.getString("keywords"),
                        rs.getString("author")
                    );
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * Get articles by category
     * @param categoryId The category ID to filter by
     * @return List of articles in the specified category
     */
    public List<Article> getArticlesByCategory(int categoryId) {
        List<Article> articles = new ArrayList<>();
        String sql = "SELECT a.article_id, a.title, a.content, a.summary, a.category_id, " +
                     "c.name as category_name, a.created_date, a.keywords, a.author " +
                     "FROM articles a " +
                     "JOIN categories c ON a.category_id = c.category_id " +
                     "WHERE a.category_id = ? " +
                     "ORDER BY a.created_date DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, categoryId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Article article = new Article(
                        rs.getInt("article_id"),
                        rs.getString("title"),
                        rs.getString("content"),
                        rs.getString("summary"),
                        rs.getInt("category_id"),
                        rs.getString("category_name"),
                        rs.getTimestamp("created_date"),
                        rs.getString("keywords"),
                        rs.getString("author")
                    );
                    articles.add(article);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return articles;
    }
    
    /**
     * Search articles by keywords
     * @param searchTerm The search term to look for in title, content, and keywords
     * @return List of articles matching the search term
     */
    public List<Article> searchArticles(String searchTerm) {
        List<Article> articles = new ArrayList<>();
        String sql = "SELECT a.article_id, a.title, a.content, a.summary, a.category_id, " +
                     "c.name as category_name, a.created_date, a.keywords, a.author " +
                     "FROM articles a " +
                     "JOIN categories c ON a.category_id = c.category_id " +
                     "WHERE a.title LIKE ? OR a.content LIKE ? OR a.keywords LIKE ? " +
                     "ORDER BY a.created_date DESC";
        
        String searchPattern = "%" + searchTerm + "%";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            stmt.setString(3, searchPattern);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Article article = new Article(
                        rs.getInt("article_id"),
                        rs.getString("title"),
                        rs.getString("content"),
                        rs.getString("summary"),
                        rs.getInt("category_id"),
                        rs.getString("category_name"),
                        rs.getTimestamp("created_date"),
                        rs.getString("keywords"),
                        rs.getString("author")
                    );
                    articles.add(article);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return articles;
    }
    
    /**
     * Add a new article
     * @param article The article to add
     * @return true if successful, false otherwise
     */
    public boolean addArticle(Article article) {
        String sql = "INSERT INTO articles (title, content, summary, category_id, keywords, author) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, article.getTitle());
            stmt.setString(2, article.getContent());
            stmt.setString(3, article.getSummary());
            stmt.setInt(4, article.getCategoryId());
            stmt.setString(5, article.getKeywords());
            stmt.setString(6, article.getAuthor());
            
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Update an existing article
     * @param article The article with updated information
     * @return true if successful, false otherwise
     */
    public boolean updateArticle(Article article) {
        String sql = "UPDATE articles SET title = ?, content = ?, summary = ?, category_id = ?, " +
                     "keywords = ?, author = ?, updated_date = CURRENT_TIMESTAMP " +
                     "WHERE article_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, article.getTitle());
            stmt.setString(2, article.getContent());
            stmt.setString(3, article.getSummary());
            stmt.setInt(4, article.getCategoryId());
            stmt.setString(5, article.getKeywords());
            stmt.setString(6, article.getAuthor());
            stmt.setInt(7, article.getArticleId());
            
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Delete an article by ID
     * @param articleId The ID of the article to delete
     * @return true if successful, false otherwise
     */
    public boolean deleteArticle(int articleId) {
        String sql = "DELETE FROM articles WHERE article_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, articleId);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Add a new article and return the generated ID
     * @param article The article to add
     * @return the generated article ID, or -1 if failed
     */
    public int addArticleAndReturnId(Article article) {
        String sql = "INSERT INTO articles (title, content, summary, category_id, keywords, author) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, article.getTitle());
            stmt.setString(2, article.getContent());
            stmt.setString(3, article.getSummary());
            stmt.setInt(4, article.getCategoryId());
            stmt.setString(5, article.getKeywords());
            stmt.setString(6, article.getAuthor());
            
            int affectedRows = stmt.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        return generatedKeys.getInt(1);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }
    
    /**
     * Check if an article exists
     * @param articleId The ID of the article to check
     * @return true if article exists, false otherwise
     */
    public boolean articleExists(int articleId) {
        String sql = "SELECT COUNT(*) FROM articles WHERE article_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, articleId);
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
    
    /**
     * Get articles by author (username)
     * @param author The author's username
     * @return List of articles by the specified author
     */
    public List<Article> getArticlesByAuthor(String author) {
        List<Article> articles = new ArrayList<>();
        String sql = "SELECT a.article_id, a.title, a.content, a.summary, a.category_id, " +
                     "c.name as category_name, a.created_date, a.keywords, a.author " +
                     "FROM articles a " +
                     "JOIN categories c ON a.category_id = c.category_id " +
                     "WHERE a.author = ? " +
                     "ORDER BY a.created_date DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, author);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Article article = new Article(
                        rs.getInt("article_id"),
                        rs.getString("title"),
                        rs.getString("content"),
                        rs.getString("summary"),
                        rs.getInt("category_id"),
                        rs.getString("category_name"),
                        rs.getTimestamp("created_date"),
                        rs.getString("keywords"),
                        rs.getString("author")
                    );
                    articles.add(article);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return articles;
    }
    
    /**
     * Check if a user is the owner of an article
     * @param articleId The ID of the article
     * @param username The username to check
     * @return true if the user owns the article, false otherwise
     */
    public boolean isArticleOwner(int articleId, String username) {
        String sql = "SELECT COUNT(*) FROM articles WHERE article_id = ? AND author = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, articleId);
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