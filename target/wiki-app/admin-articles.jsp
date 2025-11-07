<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Article Management - SK Wiki Admin</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/wiki-style.css">
    <style>
        .admin-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }
        
        .admin-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #007acc;
        }
        
        .btn-primary {
            background-color: #007acc;
            color: white;
            padding: 0.75rem 1.5rem;
            text-decoration: none;
            border-radius: 4px;
            font-weight: bold;
            transition: background-color 0.3s;
        }
        
        .btn-primary:hover {
            background-color: #005999;
        }
        
        .articles-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            border-radius: 8px;
            overflow: hidden;
        }
        
        .articles-table th,
        .articles-table td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid #e1e1e1;
        }
        
        .articles-table th {
            background-color: #f8f9fa;
            font-weight: bold;
            color: #333;
        }
        
        .articles-table tr:hover {
            background-color: #f8f9fa;
        }
        
        .action-buttons {
            display: flex;
            gap: 0.5rem;
        }
        
        .btn-small {
            padding: 0.25rem 0.75rem;
            font-size: 0.875rem;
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
        
        .btn-delete {
            background-color: #dc3545;
            color: white;
        }
        
        .btn-delete:hover {
            background-color: #c82333;
        }
        
        .article-title {
            font-weight: bold;
            color: #007acc;
        }
        
        .article-summary {
            color: #666;
            font-size: 0.875rem;
            max-width: 300px;
        }
        
        .category-badge {
            background-color: #e9ecef;
            color: #495057;
            padding: 0.25rem 0.5rem;
            border-radius: 12px;
            font-size: 0.75rem;
            font-weight: bold;
        }
        
        .date-text {
            color: #6c757d;
            font-size: 0.875rem;
        }
        
        .no-articles {
            text-align: center;
            padding: 3rem;
            color: #6c757d;
        }
        
        .alert {
            padding: 1rem;
            margin-bottom: 1rem;
            border: 1px solid transparent;
            border-radius: 4px;
        }
        
        .alert-success {
            color: #155724;
            background-color: #d4edda;
            border-color: #c3e6cb;
        }
        
        .alert-error {
            color: #721c24;
            background-color: #f8d7da;
            border-color: #f5c6cb;
        }
        
        .stats-summary {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 2rem;
        }
        
        .stat-card {
            background: white;
            padding: 1.5rem;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            text-align: center;
        }
        
        .stat-number {
            font-size: 2rem;
            font-weight: bold;
            color: #007acc;
        }
        
        .stat-label {
            color: #6c757d;
            font-size: 0.875rem;
            margin-top: 0.5rem;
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
                <a href="${pageContext.request.contextPath}/admin/articles" class="active">Admin</a>
            </div>
        </div>
    </nav>

    <div class="admin-container">
        <!-- Success/Error Messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">
                ${successMessage}
            </div>
        </c:if>
        
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">
                ${errorMessage}
            </div>
        </c:if>

        <!-- Header -->
        <div class="admin-header">
            <h1>Article Management</h1>
            <a href="${pageContext.request.contextPath}/admin/articles?action=new" class="btn-primary">
                + Create New Article
            </a>
        </div>

        <!-- Statistics Summary -->
        <div class="stats-summary">
            <div class="stat-card">
                <div class="stat-number">${articles.size()}</div>
                <div class="stat-label">Total Articles</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${categories.size()}</div>
                <div class="stat-label">Categories</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <c:set var="totalViews" value="0" />
                    <c:forEach var="article" items="${articles}">
                        <c:set var="totalViews" value="${totalViews + 1}" />
                    </c:forEach>
                    ${totalViews}
                </div>
                <div class="stat-label">Published</div>
            </div>
        </div>

        <!-- Articles Table -->
        <c:choose>
            <c:when test="${empty articles}">
                <div class="no-articles">
                    <h3>No articles found</h3>
                    <p>Start by creating your first article.</p>
                    <a href="${pageContext.request.contextPath}/admin/articles?action=new" class="btn-primary">
                        Create First Article
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <table class="articles-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>Category</th>
                            <th>Author</th>
                            <th>Created Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="article" items="${articles}">
                            <tr>
                                <td>${article.articleId}</td>
                                <td>
                                    <div class="article-title">${article.title}</div>
                                    <div class="article-summary">${article.summary}</div>
                                </td>
                                <td>
                                    <span class="category-badge">${article.categoryName}</span>
                                </td>
                                <td>${article.author}</td>
                                <td class="date-text">
                                    <fmt:formatDate value="${article.createdDate}" pattern="MMM dd, yyyy HH:mm" />
                                </td>
                                <td>
                                    <div class="action-buttons">
                                        <a href="${pageContext.request.contextPath}/admin/articles?action=view&id=${article.articleId}" 
                                           class="btn-small btn-view">View</a>
                                        <a href="${pageContext.request.contextPath}/admin/articles?action=edit&id=${article.articleId}" 
                                           class="btn-small btn-edit">Edit</a>
                                        <a href="${pageContext.request.contextPath}/admin/articles?action=delete&id=${article.articleId}" 
                                           class="btn-small btn-delete"
                                           onclick="return confirm('Are you sure you want to delete this article? This action cannot be undone.')">Delete</a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>

    <footer class="footer">
        <div class="footer-content">
            <p>&copy; 2025 SK Wiki. All rights reserved.</p>
            <p>Admin Panel - Article Management</p>
        </div>
    </footer>
</body>
</html>