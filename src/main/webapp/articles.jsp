<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Articles - SK Wiki</title>
    <link rel="stylesheet" href="css/wiki-style.css">
    <style>
        .btn-secondary {
            background: #6c757d !important;
            color: white !important;
        }
        .btn-secondary:hover {
            background: #5a6268 !important;
        }
        .btn-danger {
            background: #dc3545 !important;
            color: white !important;
        }
        .btn-danger:hover {
            background: #c82333 !important;
        }
    </style>
</head>
<body>
    <!-- Navigation Header -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="nav-brand">
                <h1>SK Wiki</h1>
            </div>
            <ul class="nav-menu">
                <li><a href="home" class="nav-link">Home</a></li>
                <li><a href="articles" class="nav-link active">Articles</a></li>
                <li><a href="categories" class="nav-link">Categories</a></li>
                <c:choose>
                    <c:when test="${sessionScope.isLoggedIn}">
                        <li><a href="user/articles" class="nav-link">My Articles</a></li>
                        <c:if test="${sessionScope.isAdmin}">
                            <li><a href="admin" class="nav-link">Admin</a></li>
                        </c:if>
                        <li><a href="logout" class="nav-link">Logout (${sessionScope.username})</a></li>
                    </c:when>
                    <c:otherwise>
                        <li><a href="login" class="nav-link">Login</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </nav>

    <!-- Search Bar -->
    <div class="search-container">
        <form action="${pageContext.request.contextPath}/articles" method="get" class="search-form">
            <input type="text" name="search" placeholder="Search articles by keywords..." class="search-input" 
                   value="<c:out value='${searchTerm}'/>">
            <button type="submit" class="search-btn">🔍 Search</button>
        </form>
    </div>

    <!-- Main Content -->
    <div class="container">
        <!-- Breadcrumb -->
        <div class="breadcrumb">
            <a href="home">Home</a> > 
            <c:choose>
                <c:when test="${isSearchResult}">
                    <span>Search Results for "<c:out value='${searchTerm}'/>"</span>
                </c:when>
                <c:otherwise>
                    <span>All Articles</span>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Page Header -->
        <div class="page-header">
            <c:choose>
                <c:when test="${isSearchResult}">
                    <h2>🔍 Search Results</h2>
                    <p>Found <c:out value="${articles.size()}"/> article(s) matching "<c:out value='${searchTerm}'/>"</p>
                </c:when>
                <c:otherwise>
                    <h2>📖 All Articles</h2>
                    <p>Browse our complete collection of articles across all categories</p>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Articles List -->
        <div class="section">
            <c:choose>
                <c:when test="${not empty articles}">
                    <div class="article-list">
                        <c:forEach items="${articles}" var="article">
                            <div class="article-item">
                                <h4><c:out value="${article.title}"/></h4>
                                <div class="meta">
                                    <span class="category">📂 <c:out value="${article.categoryName}"/></span> |
                                    <span class="author">👤 <c:out value="${article.author}"/></span> |
                                    <span class="date">📅 <fmt:formatDate value="${article.createdDate}" pattern="MMM dd, yyyy"/></span>
                                </div>
                                <p><c:out value="${article.summary}"/></p>
                                <div class="article-keywords">
                                    <strong>Keywords:</strong> <c:out value="${article.keywords}"/>
                                </div>
                                <div class="article-actions" style="margin-top: 1rem;">
                                    <a href="articles?action=view&id=${article.articleId}" class="btn btn-primary">Read More</a>
                                    <!-- Only show edit/delete buttons for article owner or admin -->
                                    <c:if test="${sessionScope.isLoggedIn and (article.author == sessionScope.username or sessionScope.isAdmin)}">
                                        <a href="user/articles?action=edit&id=${article.articleId}" class="btn btn-secondary" style="margin-left: 10px;">✏️ Edit</a>
                                        <a href="user/articles?action=delete&id=${article.articleId}" class="btn btn-danger" style="margin-left: 5px;"
                                           onclick="return confirm('Are you sure you want to delete this article?')">🗑️ Delete</a>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="no-content">
                        <c:choose>
                            <c:when test="${isSearchResult}">
                                <h3>No results found</h3>
                                <p>No articles match your search term "<c:out value='${searchTerm}'/>". Try using different keywords or browse all articles.</p>
                                <a href="articles" class="btn btn-primary">View All Articles</a>
                            </c:when>
                            <c:otherwise>
                                <h3>No articles available</h3>
                                <p>There are no articles in the wiki yet. Check back soon for new content!</p>
                                <a href="home" class="btn btn-primary">Back to Home</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Quick Navigation -->
        <c:if test="${not isSearchResult}">
            <div class="section">
                <h3>🔗 Quick Navigation</h3>
                <div class="quick-links">
                    <a href="categories" class="quick-link-card">
                        <h4>📂 Browse by Category</h4>
                        <p>Explore articles organized by topic</p>
                    </a>
                    <a href="home" class="quick-link-card">
                        <h4>🏠 Back to Home</h4>
                        <p>Return to the main page</p>
                    </a>
                </div>
            </div>
        </c:if>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-content">
            <p>&copy; 2025 SK Wiki. Built for BIT235 - Object Oriented Programming.</p>
        </div>
    </footer>
</body>
</html>