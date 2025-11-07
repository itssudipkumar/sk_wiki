<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - SK Wiki</title>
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
                <li><a href="home" class="nav-link active">Home</a></li>
                <li><a href="articles" class="nav-link">Articles</a></li>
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
            <input type="text" name="search" placeholder="Search articles by keywords..." class="search-input">
            <button type="submit" class="search-btn">🔍 Search</button>
        </form>
    </div>

    <!-- Main Content -->
    <div class="container">
        <!-- Welcome Section -->
        <div class="welcome-section">
            <c:choose>
                <c:when test="${sessionScope.isLoggedIn}">
                    <h2>Welcome back, ${sessionScope.username}!</h2>
                    <p>Your collaborative knowledge hub for learning and discovery. Start creating and sharing your knowledge with the community.</p>
                </c:when>
                <c:otherwise>
                    <h2>Welcome to SK Wiki</h2>
                    <p>Your collaborative knowledge hub for learning and discovery. Explore our latest articles and contribute to our growing community of knowledge.</p>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- User Dashboard for Logged-in Users -->
        <c:if test="${sessionScope.isLoggedIn}">
            <div class="section">
                <h3>🚀 Quick Actions</h3>
                <div class="quick-links">
                    <a href="user/articles?action=new" class="quick-link-card">
                        <h4>📝 Create Article</h4>
                        <p>Share your knowledge with the community</p>
                    </a>
                    <a href="user/articles" class="quick-link-card">
                        <h4>📚 My Articles</h4>
                        <p>Manage your published articles</p>
                    </a>
                    <a href="articles" class="quick-link-card">
                        <h4>🔍 Browse Articles</h4>
                        <p>Discover content from other contributors</p>
                    </a>
                </div>
            </div>
        </c:if>

        <!-- Latest Articles Section -->
        <div class="section">
            <h3>📚 Latest Articles</h3>
            <div class="articles-grid">
                <c:choose>
                    <c:when test="${not empty latestArticles}">
                        <c:forEach items="${latestArticles}" var="article">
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
                                <div class="article-keywords">
                                    <strong>Keywords:</strong> <c:out value="${article.keywords}"/>
                                </div>
                                <div class="article-actions">
                                    <a href="articles?action=view&id=${article.articleId}" class="btn btn-primary">Read More</a>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="no-content">
                            <p>No articles available yet. Check back soon for new content!</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Quick Links Section -->
        <div class="section">
            <h3>🔗 Quick Navigation</h3>
            <div class="quick-links">
                <a href="articles" class="quick-link-card">
                    <h4>📖 All Articles</h4>
                    <p>Browse our complete collection of articles</p>
                </a>
                <a href="categories" class="quick-link-card">
                    <h4>📂 Categories</h4>
                    <p>Explore articles organized by topic</p>
                </a>
                <c:choose>
                    <c:when test="${sessionScope.isLoggedIn and sessionScope.isAdmin}">
                        <a href="admin" class="quick-link-card">
                            <h4>👨‍💼 Admin Panel</h4>
                            <p>Manage content and user accounts</p>
                        </a>
                    </c:when>
                    <c:when test="${not sessionScope.isLoggedIn}">
                        <a href="login.jsp" class="quick-link-card">
                            <h4>🔐 Login / Register</h4>
                            <p>Join our community and start contributing</p>
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="user/articles" class="quick-link-card">
                            <h4>✍️ Contribute</h4>
                            <p>Create and manage your articles</p>
                        </a>
                    </c:otherwise>
                </c:choose>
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