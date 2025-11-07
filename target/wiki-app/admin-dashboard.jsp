<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - SK Wiki</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/wiki-style.css">
    <style>
        .admin-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }
        
        .dashboard-header {
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #007acc;
        }
        
        .welcome-message {
            background: linear-gradient(135deg, #007acc 0%, #005999 100%);
            color: white;
            padding: 2rem;
            border-radius: 8px;
            margin-bottom: 2rem;
            text-align: center;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        
        .stat-card {
            background: white;
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            text-align: center;
            transition: transform 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-2px);
        }
        
        .stat-number {
            font-size: 3rem;
            font-weight: bold;
            color: #007acc;
            margin-bottom: 0.5rem;
        }
        
        .stat-label {
            color: #6c757d;
            font-size: 1rem;
            font-weight: bold;
        }
        
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        
        .action-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .action-header {
            padding: 1.5rem;
            background: #f8f9fa;
            border-bottom: 1px solid #e1e1e1;
        }
        
        .action-title {
            font-size: 1.25rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 0.5rem;
        }
        
        .action-description {
            color: #6c757d;
            font-size: 0.875rem;
        }
        
        .action-body {
            padding: 1.5rem;
        }
        
        .action-buttons {
            display: flex;
            flex-direction: column;
            gap: 0.75rem;
        }
        
        .btn {
            padding: 0.75rem 1.5rem;
            border: none;
            border-radius: 4px;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            transition: all 0.3s;
        }
        
        .btn-primary {
            background-color: #007acc;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #005999;
        }
        
        .btn-success {
            background-color: #28a745;
            color: white;
        }
        
        .btn-success:hover {
            background-color: #218838;
        }
        
        .btn-warning {
            background-color: #ffc107;
            color: #212529;
        }
        
        .btn-warning:hover {
            background-color: #e0a800;
        }
        
        .recent-articles {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .recent-header {
            padding: 1.5rem;
            background: #f8f9fa;
            border-bottom: 1px solid #e1e1e1;
        }
        
        .recent-body {
            padding: 0;
        }
        
        .article-item {
            padding: 1rem 1.5rem;
            border-bottom: 1px solid #e1e1e1;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .article-item:last-child {
            border-bottom: none;
        }
        
        .article-info {
            flex: 1;
        }
        
        .article-title {
            font-weight: bold;
            color: #007acc;
            margin-bottom: 0.25rem;
        }
        
        .article-meta {
            font-size: 0.875rem;
            color: #6c757d;
        }
        
        .article-actions {
            display: flex;
            gap: 0.5rem;
        }
        
        .btn-small {
            padding: 0.25rem 0.75rem;
            font-size: 0.75rem;
            text-decoration: none;
            border-radius: 4px;
            transition: all 0.3s;
        }
        
        .btn-view {
            background-color: #28a745;
            color: white;
        }
        
        .btn-view:hover {
            background-color: #218838;
        }
        
        .btn-edit {
            background-color: #ffc107;
            color: #212529;
        }
        
        .btn-edit:hover {
            background-color: #e0a800;
        }
        
        .no-articles {
            padding: 2rem;
            text-align: center;
            color: #6c757d;
        }
        
        @media (max-width: 768px) {
            .stats-grid {
                grid-template-columns: 1fr;
            }
            
            .quick-actions {
                grid-template-columns: 1fr;
            }
            
            .article-item {
                flex-direction: column;
                align-items: flex-start;
                gap: 1rem;
            }
            
            .article-actions {
                align-self: stretch;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <a href="${pageContext.request.contextPath}/home" class="nav-brand">SK Wiki</a>
            <div class="nav-links">
                <a href="${pageContext.request.contextPath}/home">Home</a>
                <a href="${pageContext.request.contextPath}/articles">Articles</a>
                <a href="${pageContext.request.contextPath}/categories">Categories</a>
                <a href="${pageContext.request.contextPath}/admin" class="active">Admin</a>
            </div>
        </div>
    </nav>

    <div class="admin-container">
        <!-- Welcome Message -->
        <div class="welcome-message">
            <h1>Welcome to SK Wiki Admin Dashboard</h1>
            <p>Manage your wiki content, monitor statistics, and keep your knowledge base up to date.</p>
        </div>

        <!-- Statistics Overview -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-number">${totalArticles}</div>
                <div class="stat-label">Total Articles</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${totalCategories}</div>
                <div class="stat-label">Categories</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${totalCategories > 0}">
                            <fmt:formatNumber value="${totalArticles / totalCategories}" maxFractionDigits="1" />
                        </c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-label">Articles per Category</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${recentArticles.size()}</div>
                <div class="stat-label">Recent Articles</div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="quick-actions">
            <!-- Content Management -->
            <div class="action-card">
                <div class="action-header">
                    <div class="action-title">Content Management</div>
                    <div class="action-description">Create and manage articles and categories</div>
                </div>
                <div class="action-body">
                    <div class="action-buttons">
                        <a href="${pageContext.request.contextPath}/admin/articles?action=new" class="btn btn-primary">
                            📝 Create New Article
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/categories?action=new" class="btn btn-success">
                            📁 Create New Category
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/articles" class="btn btn-warning">
                            📋 Manage Articles
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-warning">
                            🗂️ Manage Categories
                        </a>
                    </div>
                </div>
            </div>

            <!-- Quick Links -->
            <div class="action-card">
                <div class="action-header">
                    <div class="action-title">Quick Navigation</div>
                    <div class="action-description">Jump to different sections of your wiki</div>
                </div>
                <div class="action-body">
                    <div class="action-buttons">
                        <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">
                            🏠 View Wiki Homepage
                        </a>
                        <a href="${pageContext.request.contextPath}/articles" class="btn btn-success">
                            📚 Browse All Articles
                        </a>
                        <a href="${pageContext.request.contextPath}/categories" class="btn btn-warning">
                            🔍 Explore Categories
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Recent Articles -->
        <div class="recent-articles">
            <div class="recent-header">
                <h2>Recent Articles</h2>
                <p>Latest articles added to your wiki</p>
            </div>
            <div class="recent-body">
                <c:choose>
                    <c:when test="${empty recentArticles}">
                        <div class="no-articles">
                            <p>No articles found. Start by creating your first article!</p>
                            <a href="${pageContext.request.contextPath}/admin/articles?action=new" class="btn btn-primary">
                                Create First Article
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="article" items="${recentArticles}">
                            <div class="article-item">
                                <div class="article-info">
                                    <div class="article-title">${article.title}</div>
                                    <div class="article-meta">
                                        By ${article.author} in ${article.categoryName} • 
                                        <fmt:formatDate value="${article.createdDate}" pattern="MMM dd, yyyy" />
                                    </div>
                                </div>
                                <div class="article-actions">
                                    <a href="${pageContext.request.contextPath}/article-view?id=${article.articleId}" 
                                       class="btn-small btn-view">View</a>
                                    <a href="${pageContext.request.contextPath}/admin/articles?action=edit&id=${article.articleId}" 
                                       class="btn-small btn-edit">Edit</a>
                                </div>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <footer class="footer">
        <div class="footer-content">
            <p>&copy; 2025 SK Wiki. All rights reserved.</p>
            <p>Admin Dashboard - Content Management System</p>
        </div>
    </footer>
</body>
</html>