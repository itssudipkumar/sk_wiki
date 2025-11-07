<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${category.name}"/> Articles - SK Wiki</title>
    <link rel="stylesheet" href="css/wiki-style.css">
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
                <li><a href="articles" class="nav-link">Articles</a></li>
                <li><a href="categories" class="nav-link active">Categories</a></li>
                <li><a href="login.jsp" class="nav-link">Admin</a></li>
            </ul>
        </div>
    </nav>

    <!-- Search Bar -->
    <div class="search-container">
        <form action="${pageContext.request.contextPath}/articles" method="get" class="search-form">
            <input type="text" name="search" placeholder="Search articles by keywords..." class="search-input">
            <button type="submit" class="search-btn">🔍 Search</button>
        </form>
    </div>

    <!-- Main Content -->
    <div class="container">
        <!-- Breadcrumb -->
        <div class="breadcrumb">
            <a href="home">Home</a> > 
            <a href="categories">Categories</a> > 
            <span><c:out value="${category.name}"/></span>
        </div>

        <!-- Page Header -->
        <div class="page-header">
            <h2>📂 <c:out value="${category.name}"/></h2>
            <p><c:out value="${category.description}"/></p>
            <p class="category-description">
                <c:out value="${articles.size()}"/> article(s) in this category
            </p>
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
                                    <span class="author">👤 <c:out value="${article.author}"/></span> |
                                    <span class="date">📅 <fmt:formatDate value="${article.createdDate}" pattern="MMM dd, yyyy"/></span>
                                </div>
                                <p><c:out value="${article.summary}"/></p>
                                <div class="article-keywords">
                                    <strong>Keywords:</strong> <c:out value="${article.keywords}"/>
                                </div>
                                <div class="article-actions">
                                    <a href="articles?action=view&id=${article.articleId}" class="btn btn-primary">Read More</a>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="no-content">
                        <h3>No articles in this category</h3>
                        <p>There are no articles in the "<c:out value="${category.name}"/>" category yet. Check back soon for new content!</p>
                        <div class="back-to-categories">
                            <a href="categories" class="btn btn-primary">View All Categories</a>
                            <a href="articles" class="btn btn-secondary">Browse All Articles</a>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Quick Navigation -->
        <div class="section">
            <h3>🔗 Quick Navigation</h3>
            <div class="quick-links">
                <a href="categories" class="quick-link-card">
                    <h4>📂 All Categories</h4>
                    <p>Browse other article categories</p>
                </a>
                <a href="articles" class="quick-link-card">
                    <h4>📖 All Articles</h4>
                    <p>View articles from all categories</p>
                </a>
                <a href="home" class="quick-link-card">
                    <h4>🏠 Back to Home</h4>
                    <p>Return to the main page</p>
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