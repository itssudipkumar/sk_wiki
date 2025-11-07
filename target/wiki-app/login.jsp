<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Wiki Login</title>
    <style>
        body {
            background: #f4f6fb;
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        
        /* Navigation Bar */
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
        .login-container {
            background: #fff;
            max-width: 350px;
            margin: 40px auto;
            padding: 32px 28px 24px 28px;
            border-radius: 10px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
        }
        .login-container h2 {
            text-align: center;
            margin-bottom: 24px;
            color: #2d3a4b;
        }
        .error-message {
            background: #fee;
            color: #c33;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 15px;
            border-left: 4px solid #c33;
        }
        .success-message {
            background: #efe;
            color: #3c3;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 15px;
            border-left: 4px solid #3c3;
        }
        .login-container label {
            display: block;
            margin-bottom: 6px;
            color: #4a5a6a;
            font-size: 15px;
        }
        .login-container input[type="text"],
        .login-container input[type="password"] {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 18px;
            border: 1px solid #cfd8dc;
            border-radius: 5px;
            font-size: 15px;
            background: #f9fafb;
        }
        .login-container input[type="submit"] {
            width: 48%;
            padding: 10px 0;
            margin-right: 2%;
            border: none;
            border-radius: 5px;
            background: #3f51b5;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.2s;
        }
        .login-container input[type="submit"]:last-child {
            margin-right: 0;
            background: #607d8b;
        }
        .login-container input[type="submit"]:hover {
            background: #283593;
        }
        .login-container input[type="submit"]:last-child:hover {
            background: #455a64;
        }
    </style>
</head>
<body>
<!-- Navigation Bar -->
<nav class="navbar">
    <div class="navbar-content">
        <div class="navbar-brand">
            <a href="${pageContext.request.contextPath}/home">📚 SK Wiki</a>
        </div>
        <ul class="navbar-nav">
            <li><a href="${pageContext.request.contextPath}/home">🏠 Home</a></li>
            <li><a href="${pageContext.request.contextPath}/articles">📖 Articles</a></li>
            <li><a href="${pageContext.request.contextPath}/categories">📂 Categories</a></li>
        </ul>
    </div>
</nav>

<div class="login-container">
    <h2>Wiki Login</h2>
    
    <!-- Display error message if any -->
    <c:if test="${not empty errorMessage}">
        <div class="error-message">
            ${errorMessage}
        </div>
    </c:if>
    
    <!-- Display success message if any -->
    <c:if test="${not empty successMessage}">
        <div class="success-message">
            ${successMessage}
        </div>
    </c:if>
    
    <form action="login" method="post">
        <label for="username">Username</label>
        <input type="text" id="username" name="username" required>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" required>

        <input type="submit" name="submitType" value="Login">
        <input type="submit" name="submitType" value="Register">
    </form>
    
    <div style="text-align: center; margin-top: 15px;">
        <p>Don't have an account? <a href="register" style="color: #3f51b5;">Create one here</a></p>
    </div>
</div>
</body>
</html>