<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Articles - SK Wiki</title>
    <link rel="stylesheet" href="../css/wiki-style.css">
    <style>
        .user-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            margin-bottom: 30px;
        }
        .user-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        .welcome-text h2 {
            margin: 0;
            font-size: 2.2em;
        }
        .welcome-text p {
            margin: 5px 0 0 0;
            opacity: 0.9;
        }
        .user-actions {
            display: flex;
            gap: 15px;
        }
        .btn-create {
            background: #27ae60;
            color: white;
            padding: 12px 24px;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-create:hover {
            background: #2ecc71;
            transform: translateY(-2px);
        }
        .btn-logout {
            background: #e74c3c;
            color: white;
            padding: 12px 24px;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-logout:hover {
            background: #c0392b;
            transform: translateY(-2px);
        }
        .articles-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }
        .article-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.1);
            padding: 24px;
            transition: all 0.3s ease;
            border: 1px solid #e1e8ed;
        }
        .article-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 32px rgba(0,0,0,0.15);
        }
        .article-header h4 {
            color: #2c3e50;
            margin: 0 0 10px 0;
            font-size: 1.3em;
            line-height: 1.4;
        }
        .article-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            font-size: 0.9em;
            color: #7f8c8d;
        }
        .category-badge {
            background: #3498db;
            color: white;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.8em;
            font-weight: 500;
        }
        .article-summary {
            color: #555;
            line-height: 1.6;
            margin-bottom: 15px;
        }
        .article-keywords {
            font-size: 0.85em;
            color: #7f8c8d;
            margin-bottom: 20px;
        }
        .article-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }
        .btn-small {
            padding: 8px 16px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 0.9em;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .btn-view {
            background: #3498db;
            color: white;
        }
        .btn-view:hover {
            background: #2980b9;
        }
        .btn-edit {
            background: #f39c12;
            color: white;
        }
        .btn-edit:hover {
            background: #e67e22;
        }
        .btn-delete {
            background: #e74c3c;
            color: white;
        }
        .btn-delete:hover {
            background: #c0392b;
        }
        .no-articles {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.1);
        }
        .no-articles h3 {
            color: #7f8c8d;
            margin-bottom: 15px;
        }
        .no-articles p {
            color: #95a5a6;
            margin-bottom: 25px;
        }
        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 6px;
            font-weight: 500;
        }
        .alert-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            color: #3498db;
            text-decoration: none;
            font-weight: 500;
        }
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <!-- User Header -->
    <div class="user-header">
        <div class="user-info">
            <div class="welcome-text">
                <h2>Welcome, ${currentUser}!</h2>
                <p>Manage your wiki articles</p>
            </div>
            <div class="user-actions">
                <a href="${pageContext.request.contextPath}/user/articles?action=new" class="btn-create">
                    ✏️ Create New Article
                </a>
                <a href="${pageContext.request.contextPath}/home" class="btn-logout">
                    🏠 Back to Home
                </a>
                <a href="${pageContext.request.contextPath}/logout" class="btn-logout">
                    🚪 Logout
                </a>
            </div>
        </div>
    </div>

    <div class="container">
        <!-- Back Link -->
        <a href="${pageContext.request.contextPath}/home" class="back-link">← Back to Home</a>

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

        <!-- Articles Section -->
        <div class="section">
            <h3>📚 Your Articles</h3>
            <c:choose>
                <c:when test="${not empty articles}">
                    <div class="articles-grid">
                        <c:forEach items="${articles}" var="article">
                            <div class="article-card">
                                <div class="article-header">
                                    <h4><c:out value="${article.title}"/></h4>
                                    <span class="category-badge"><c:out value="${article.categoryName}"/></span>
                                </div>
                                <div class="article-meta">
                                    <span class="author">By: <c:out value="${article.author}"/></span>
                                    <span class="date">
                                        <fmt:formatDate value="${article.createdDate}" pattern="MMM dd, yyyy"/>
                                    </span>
                                </div>
                                <div class="article-summary">
                                    <p><c:out value="${article.summary}"/></p>
                                </div>
                                <c:if test="${not empty article.keywords}">
                                    <div class="article-keywords">
                                        <strong>Keywords:</strong> <c:out value="${article.keywords}"/>
                                    </div>
                                </c:if>
                                <div class="article-actions">
                                    <a href="${pageContext.request.contextPath}/user/articles?action=view&id=${article.articleId}" 
                                       class="btn-small btn-view">👁️ View</a>
                                    <!-- Only show edit/delete for user's own articles -->
                                    <c:if test="${article.author == currentUser or sessionScope.isAdmin}">
                                        <a href="${pageContext.request.contextPath}/user/articles?action=edit&id=${article.articleId}" 
                                           class="btn-small btn-edit">✏️ Edit</a>
                                        <a href="${pageContext.request.contextPath}/user/articles?action=delete&id=${article.articleId}" 
                                           class="btn-small btn-delete"
                                           onclick="return confirm('Are you sure you want to delete this article?')">🗑️ Delete</a>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="no-articles">
                        <h3>📝 No Articles Yet</h3>
                        <p>You haven't created any articles yet. Start sharing your knowledge!</p>
                        <a href="${pageContext.request.contextPath}/user/articles?action=new" class="btn-create">
                            Create Your First Article
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-content">
            <p>&copy; 2025 SK Wiki. Built for BIT235 - Object Oriented Programming.</p>
        </div>
    </footer>
</body>
</html>