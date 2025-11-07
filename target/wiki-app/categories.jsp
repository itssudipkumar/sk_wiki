<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Categories - SK Wiki</title>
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
        <!-- Breadcrumb -->
        <div class="breadcrumb">
            <a href="home">Home</a> > <span>Categories</span>
        </div>

        <!-- Page Header -->
        <div class="page-header">
            <h2>📂 Article Categories</h2>
            <p>Explore our articles organized by topic and subject area</p>
        </div>

        <!-- Categories Grid -->
        <div class="section">
            <c:choose>
                <c:when test="${not empty categories}">
                    <div class="categories-grid">
                        <c:forEach items="${categories}" var="category">
                            <div class="category-card">
                                <h3><c:out value="${category.name}"/></h3>
                                <p><c:out value="${category.description}"/></p>
                                <a href="categories?action=view&id=${category.categoryId}" class="btn btn-primary">
                                    View Articles
                                </a>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="no-content">
                        <h3>No categories available</h3>
                        <p>There are no categories in the wiki yet. Check back soon for organized content!</p>
                        <a href="home" class="btn btn-primary">Back to Home</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Quick Navigation -->
        <div class="section">
            <h3>🔗 Quick Navigation</h3>
            <div class="quick-links">
                <a href="articles" class="quick-link-card">
                    <h4>📖 All Articles</h4>
                    <p>Browse all articles regardless of category</p>
                </a>
                <a href="home" class="quick-link-card">
                    <h4>🏠 Back to Home</h4>
                    <p>Return to the main page</p>
                </a>
                <a href="login.jsp" class="quick-link-card">
                    <h4>👨‍💼 Admin Panel</h4>
                    <p>Manage categories and content</p>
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