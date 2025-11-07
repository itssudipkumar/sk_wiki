<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>SK Wiki - Welcome</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/wiki-style.css">
    <style>
        .welcome-container {
            max-width: 800px;
            margin: 2rem auto;
            padding: 2rem;
            text-align: center;
        }
        .welcome-actions {
            margin-top: 2rem;
        }
        .welcome-actions a {
            display: inline-block;
            margin: 0.5rem;
            padding: 1rem 2rem;
            background: #007acc;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-weight: bold;
        }
        .welcome-actions a:hover {
            background: #005999;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <a href="${pageContext.request.contextPath}/" class="nav-brand">SK Wiki</a>
            <div class="nav-links">
                <a href="${pageContext.request.contextPath}/home">Home</a>
                <a href="${pageContext.request.contextPath}/articles">Articles</a>
                <a href="${pageContext.request.contextPath}/categories">Categories</a>
                <a href="${pageContext.request.contextPath}/login">Login</a>
            </div>
        </div>
    </nav>

    <div class="welcome-container">
        <h1>Welcome to SK Wiki</h1>
        <p>Your knowledge base for articles and information.</p>
        
        <div class="welcome-actions">
            <a href="${pageContext.request.contextPath}/home">Enter Wiki</a>
            <a href="${pageContext.request.contextPath}/articles">Browse Articles</a>
            <a href="${pageContext.request.contextPath}/categories">View Categories</a>
            <a href="${pageContext.request.contextPath}/login">Admin Login</a>
        </div>
    </div>
</body>
</html>
