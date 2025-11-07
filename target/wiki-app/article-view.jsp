<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${article.title}"/> - SK Wiki</title>
    <link rel="stylesheet" href="css/wiki-style.css">
    <style>
        .article-content {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            padding: 40px;
            margin: 30px 0;
            max-width: 900px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .article-content h1 {
            color: #2c3e50;
            font-size: 2.5em;
            line-height: 1.3;
            margin-bottom: 30px;
            border-bottom: 3px solid #3498db;
            padding-bottom: 15px;
        }
        
        .article-meta-info {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 25px;
            margin-bottom: 35px;
            border-left: 4px solid #3498db;
        }
        
        .meta-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #e9ecef;
        }
        
        .meta-item:last-child {
            border-bottom: none;
        }
        
        .meta-item strong {
            color: #495057;
            font-weight: 600;
            min-width: 120px;
        }
        
        .meta-item span {
            color: #6c757d;
            text-align: right;
            flex: 1;
        }
        
        .article-body {
            line-height: 1.8;
            font-size: 1.1em;
            color: #2c3e50;
        }
        
        .article-body p {
            margin-bottom: 20px;
        }
        
        .article-body h2, .article-body h3, .article-body h4 {
            color: #2c3e50;
            margin-top: 30px;
            margin-bottom: 15px;
        }
        
        .article-body h2 {
            font-size: 1.8em;
            border-bottom: 2px solid #e9ecef;
            padding-bottom: 10px;
        }
        
        .article-body h3 {
            font-size: 1.5em;
        }
        
        .article-body h4 {
            font-size: 1.3em;
        }
        
        .article-body ul, .article-body ol {
            margin-left: 20px;
            margin-bottom: 20px;
        }
        
        .article-body li {
            margin-bottom: 8px;
        }
        
        .article-body blockquote {
            background: #f8f9fa;
            border-left: 4px solid #3498db;
            margin: 20px 0;
            padding: 15px 20px;
            font-style: italic;
        }
        
        .article-body code {
            background: #f8f9fa;
            padding: 2px 6px;
            border-radius: 4px;
            font-family: 'Courier New', monospace;
            color: #e74c3c;
        }
        
        .article-body pre {
            background: #2c3e50;
            color: #ecf0f1;
            padding: 20px;
            border-radius: 8px;
            overflow-x: auto;
            margin: 20px 0;
        }
        
        .article-actions {
            margin-top: 40px;
            padding-top: 30px;
            border-top: 2px solid #e9ecef;
            display: flex;
            gap: 15px;
            justify-content: center;
        }
        
        .article-actions .btn {
            padding: 12px 24px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-edit {
            background: #f39c12;
            color: white;
        }
        
        .btn-edit:hover {
            background: #e67e22;
            transform: translateY(-2px);
        }
        
        .btn-delete {
            background: #e74c3c;
            color: white;
        }
        
        .btn-delete:hover {
            background: #c0392b;
            transform: translateY(-2px);
        }
        
        .breadcrumb {
            background: rgba(255,255,255,0.9);
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 0.95em;
        }
        
        .breadcrumb a {
            color: #3498db;
            text-decoration: none;
        }
        
        .breadcrumb a:hover {
            text-decoration: underline;
        }
        
        @media (max-width: 768px) {
            .article-content {
                padding: 25px;
                margin: 15px;
            }
            
            .article-content h1 {
                font-size: 2em;
            }
            
            .meta-item {
                flex-direction: column;
                align-items: flex-start;
                gap: 5px;
            }
            
            .meta-item span {
                text-align: left;
            }
        }
        
        /* Comments Section Styling */
        .comments-section {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            padding: 40px;
            margin: 30px 0;
            max-width: 900px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .comments-section h3 {
            color: #2c3e50;
            font-size: 1.8em;
            margin-bottom: 30px;
            border-bottom: 2px solid #3498db;
            padding-bottom: 10px;
        }
        
        .add-comment-form {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 25px;
            margin-bottom: 30px;
            border: 1px solid #e9ecef;
        }
        
        .add-comment-form h4 {
            color: #495057;
            margin-bottom: 20px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #495057;
            font-weight: 600;
        }
        
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            font-size: 14px;
            box-sizing: border-box;
            transition: border-color 0.3s ease;
        }
        
        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 0 2px rgba(52, 152, 219, 0.2);
        }
        
        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        .btn-primary {
            background: #3498db;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .btn-primary:hover {
            background: #2980b9;
            transform: translateY(-2px);
        }
        
        .comments-list {
            margin-top: 30px;
        }
        
        .comment-item {
            background: #fdfdfd;
            border: 1px solid #e9ecef;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
            transition: box-shadow 0.3s ease;
        }
        
        .comment-item:hover {
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        
        .comment-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
            padding-bottom: 8px;
            border-bottom: 1px solid #e9ecef;
        }
        
        .commenter-name {
            color: #3498db;
            font-size: 1.1em;
        }
        
        .comment-date {
            color: #6c757d;
            font-size: 0.9em;
        }
        
        .delete-comment {
            color: #e74c3c;
            text-decoration: none;
            font-size: 1.2em;
            padding: 5px;
            border-radius: 4px;
            transition: background-color 0.3s ease;
        }
        
        .delete-comment:hover {
            background-color: #f8d7da;
        }
        
        .comment-text {
            color: #495057;
            line-height: 1.6;
            font-size: 1em;
        }
        
        .no-comments {
            text-align: center;
            padding: 40px 20px;
            color: #6c757d;
            font-style: italic;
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
        
        /* Navigation Bar Styles */
        .navbar {
            background: #2c3e50;
            padding: 12px 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .navbar-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar-brand a {
            color: #ecf0f1;
            text-decoration: none;
            font-size: 24px;
            font-weight: bold;
        }
        .navbar-nav {
            display: flex;
            list-style: none;
            margin: 0;
            padding: 0;
            gap: 24px;
        }
        .navbar-nav a {
            color: #bdc3c7;
            text-decoration: none;
            padding: 8px 12px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }
        .navbar-nav a:hover {
            background: #34495e;
            color: #ecf0f1;
        }
    </style>
</head>
<body>
    <!-- Navigation Header -->
    <nav class="navbar">
        <div class="navbar-content">
            <div class="navbar-brand">
                <a href="${pageContext.request.contextPath}/home">📚 SK Wiki</a>
            </div>
            <ul class="navbar-nav">
                <li><a href="${pageContext.request.contextPath}/home">🏠 Home</a></li>
                <li><a href="${pageContext.request.contextPath}/articles">📖 Articles</a></li>
                <li><a href="${pageContext.request.contextPath}/categories">📂 Categories</a></li>
                <c:choose>
                    <c:when test="${sessionScope.isLoggedIn}">
                        <li><a href="${pageContext.request.contextPath}/user/articles">✍️ My Articles</a></li>
                        <c:if test="${sessionScope.isAdmin}">
                            <li><a href="${pageContext.request.contextPath}/admin">⚙️ Admin</a></li>
                        </c:if>
                        <li><a href="${pageContext.request.contextPath}/logout">🚪 Logout (${sessionScope.username})</a></li>
                    </c:when>
                    <c:otherwise>
                        <li><a href="${pageContext.request.contextPath}/login">🔑 Login</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container">
        <!-- Breadcrumb -->
        <div class="breadcrumb">
            <a href="home">Home</a> > 
            <a href="articles">Articles</a> > 
            <a href="categories?action=view&id=${article.categoryId}"><c:out value="${article.categoryName}"/></a> >
            <span><c:out value="${article.title}"/></span>
        </div>

        <!-- Article Content -->
        <div class="article-content">
            <!-- Article Header -->
            <h1><c:out value="${article.title}"/></h1>
            
            <!-- Article Metadata -->
            <div class="article-meta-info">
                <div class="meta-item">
                    <strong>Category</strong>
                    <span><c:out value="${article.categoryName}"/></span>
                </div>
                <div class="meta-item">
                    <strong>Author</strong>
                    <span><c:out value="${article.author}"/></span>
                </div>
                <div class="meta-item">
                    <strong>Created Date</strong>
                    <span><fmt:formatDate value="${article.createdDate}" pattern="MMMM dd, yyyy 'at' HH:mm"/></span>
                </div>
                <div class="meta-item">
                    <strong>Keywords</strong>
                    <span><c:out value="${article.keywords}"/></span>
                </div>
            </div>

            <!-- Article Body -->
            <div class="article-body">
                <c:out value="${article.content}" escapeXml="false"/>
            </div>
            
            <!-- Article Actions for Owner/Admin -->
            <c:if test="${sessionScope.isLoggedIn and (article.author == sessionScope.username or sessionScope.isAdmin)}">
                <div class="article-actions">
                    <a href="${pageContext.request.contextPath}/user/articles?action=edit&id=${article.articleId}" class="btn btn-edit">✏️ Edit Article</a>
                    <a href="${pageContext.request.contextPath}/user/articles?action=delete&id=${article.articleId}" class="btn btn-delete"
                       onclick="return confirm('Are you sure you want to delete this article?')">🗑️ Delete Article</a>
                </div>
            </c:if>
        </div>

        <!-- Comments Section -->
        <div class="comments-section">
            <h3>💬 Comments (<c:out value="${comments.size()}"/>)</h3>
            
            <!-- Success/Error Messages -->
            <c:if test="${param.success == 'comment_added'}">
                <div class="alert alert-success">Comment added successfully!</div>
            </c:if>
            <c:if test="${param.success == 'comment_deleted'}">
                <div class="alert alert-success">Comment deleted successfully!</div>
            </c:if>
            <c:if test="${param.error == 'invalid_comment'}">
                <div class="alert alert-error">Please provide a valid comment and name.</div>
            </c:if>
            <c:if test="${param.error == 'comment_failed'}">
                <div class="alert alert-error">Failed to add comment. Please try again.</div>
            </c:if>
            <c:if test="${param.error == 'unauthorized'}">
                <div class="alert alert-error">You can only delete your own comments.</div>
            </c:if>
            
            <!-- Add Comment Form -->
            <div class="add-comment-form">
                <h4>Add a Comment</h4>
                <form action="${pageContext.request.contextPath}/comments" method="post">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="articleId" value="${article.articleId}">
                    
                    <c:choose>
                        <c:when test="${sessionScope.isLoggedIn}">
                            <input type="hidden" name="commenterName" value="${sessionScope.username}">
                            <p><strong>Commenting as:</strong> ${sessionScope.username}</p>
                        </c:when>
                        <c:otherwise>
                            <div class="form-group">
                                <label for="commenterName">Your Name:</label>
                                <input type="text" id="commenterName" name="commenterName" required 
                                       placeholder="Enter your name" maxlength="50">
                            </div>
                        </c:otherwise>
                    </c:choose>
                    
                    <div class="form-group">
                        <label for="commentText">Your Comment:</label>
                        <textarea id="commentText" name="commentText" required 
                                  placeholder="Share your thoughts about this article..." 
                                  maxlength="1000" rows="4"></textarea>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">💬 Post Comment</button>
                </form>
            </div>
            
            <!-- Comments List -->
            <div class="comments-list">
                <c:choose>
                    <c:when test="${not empty comments}">
                        <c:forEach items="${comments}" var="comment">
                            <div class="comment-item">
                                <div class="comment-header">
                                    <strong class="commenter-name">
                                        <c:out value="${comment.commenterName}"/>
                                    </strong>
                                    <span class="comment-date">
                                        <fmt:formatDate value="${comment.createdDate}" pattern="MMM dd, yyyy 'at' HH:mm"/>
                                    </span>
                                    <!-- Delete button for comment owner or admin -->
                                    <c:if test="${sessionScope.isLoggedIn and (comment.commenterName == sessionScope.username or sessionScope.isAdmin)}">
                                        <a href="${pageContext.request.contextPath}/comments?action=delete&commentId=${comment.commentId}&articleId=${article.articleId}" 
                                           class="delete-comment"
                                           onclick="return confirm('Are you sure you want to delete this comment?')">🗑️</a>
                                    </c:if>
                                </div>
                                <div class="comment-text">
                                    <c:out value="${comment.commentText}"/>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="no-comments">
                            <p>No comments yet. Be the first to share your thoughts!</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Navigation Actions -->
        <div class="section">
            <div class="quick-links">
                <a href="articles" class="quick-link-card">
                    <h4>📖 All Articles</h4>
                    <p>Browse more articles</p>
                </a>
                <a href="categories?action=view&id=${article.categoryId}" class="quick-link-card">
                    <h4>📂 <c:out value="${article.categoryName}"/></h4>
                    <p>More articles in this category</p>
                </a>
                <a href="home" class="quick-link-card">
                    <h4>🏠 Home</h4>
                    <p>Back to main page</p>
                </a>
            </div>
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