<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Category Management - SK Wiki Admin</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/wiki-style.css">
    <style>
        .admin-container {
            max-width: 1000px;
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
        
        .categories-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 1.5rem;
        }
        
        .category-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .category-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.15);
        }
        
        .category-header {
            padding: 1.5rem;
            background: linear-gradient(135deg, #007acc 0%, #005999 100%);
            color: white;
        }
        
        .category-name {
            font-size: 1.25rem;
            font-weight: bold;
            margin-bottom: 0.5rem;
        }
        
        .category-stats {
            font-size: 0.875rem;
            opacity: 0.9;
        }
        
        .category-body {
            padding: 1.5rem;
        }
        
        .category-description {
            color: #666;
            line-height: 1.6;
            margin-bottom: 1.5rem;
            min-height: 3rem;
        }
        
        .category-actions {
            display: flex;
            gap: 0.5rem;
        }
        
        .btn-small {
            padding: 0.5rem 1rem;
            font-size: 0.875rem;
            text-decoration: none;
            border-radius: 4px;
            text-align: center;
            transition: all 0.3s;
            flex: 1;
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
        
        .btn-delete:disabled {
            background-color: #6c757d;
            cursor: not-allowed;
        }
        
        .no-categories {
            grid-column: 1 / -1;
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
            display: flex;
            gap: 1rem;
            margin-bottom: 2rem;
        }
        
        .stat-card {
            background: white;
            padding: 1.5rem;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            text-align: center;
            flex: 1;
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
        
        .empty-description {
            color: #999;
            font-style: italic;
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
                <a href="${pageContext.request.contextPath}/admin/categories" class="active">Admin</a>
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
            <h1>Category Management</h1>
            <a href="${pageContext.request.contextPath}/admin/categories?action=new" class="btn-primary">
                + Create New Category
            </a>
        </div>

        <!-- Statistics Summary -->
        <div class="stats-summary">
            <div class="stat-card">
                <div class="stat-number">${categories.size()}</div>
                <div class="stat-label">Total Categories</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <c:set var="totalArticles" value="0" />
                    <c:forEach var="category" items="${categories}">
                        <c:set var="totalArticles" value="${totalArticles + category.articleCount}" />
                    </c:forEach>
                    ${totalArticles}
                </div>
                <div class="stat-label">Total Articles</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${not empty categories}">
                            <fmt:formatNumber value="${totalArticles / categories.size()}" maxFractionDigits="1" />
                        </c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-label">Avg Articles/Category</div>
            </div>
        </div>

        <!-- Categories Grid -->
        <div class="categories-grid">
            <c:choose>
                <c:when test="${empty categories}">
                    <div class="no-categories">
                        <h3>No categories found</h3>
                        <p>Start by creating your first category to organize articles.</p>
                        <a href="${pageContext.request.contextPath}/admin/categories?action=new" class="btn-primary">
                            Create First Category
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="category" items="${categories}">
                        <div class="category-card">
                            <div class="category-header">
                                <div class="category-name">${category.name}</div>
                                <div class="category-stats">
                                    ${category.articleCount} article${category.articleCount != 1 ? 's' : ''}
                                </div>
                            </div>
                            <div class="category-body">
                                <div class="category-description">
                                    <c:choose>
                                        <c:when test="${not empty category.description}">
                                            ${category.description}
                                        </c:when>
                                        <c:otherwise>
                                            <span class="empty-description">No description provided</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="category-actions">
                                    <a href="${pageContext.request.contextPath}/admin/categories?action=view&id=${category.categoryId}" 
                                       class="btn-small btn-view">View</a>
                                    <a href="${pageContext.request.contextPath}/admin/categories?action=edit&id=${category.categoryId}" 
                                       class="btn-small btn-edit">Edit</a>
                                    <c:choose>
                                        <c:when test="${category.articleCount > 0}">
                                            <span class="btn-small btn-delete" 
                                                  style="cursor: not-allowed; opacity: 0.6;"
                                                  title="Cannot delete category with articles">Delete</span>
                                        </c:when>
                                        <c:otherwise>
                                            <a href="${pageContext.request.contextPath}/admin/categories?action=delete&id=${category.categoryId}" 
                                               class="btn-small btn-delete"
                                               onclick="return confirm('Are you sure you want to delete this category? This action cannot be undone.')">Delete</a>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <footer class="footer">
        <div class="footer-content">
            <p>&copy; 2025 SK Wiki. All rights reserved.</p>
            <p>Admin Panel - Category Management</p>
        </div>
    </footer>
</body>
</html>