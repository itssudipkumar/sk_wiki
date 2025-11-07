<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - SK Wiki</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            background: #f4f4f4; 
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
        
        .register-container {
            width: 350px;
            margin: 40px auto;
            padding: 30px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        .register-container h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }
        .error-message {
            background: #fee;
            color: #c33;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 15px;
            border-left: 4px solid #c33;
        }
        .success-message {
            background: #efe;
            color: #3c3;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 15px;
            border-left: 4px solid #3c3;
        }
        .register-container label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #555;
        }
        .register-container input[type="text"],
        .register-container input[type="password"],
        .register-container input[type="email"] {
            width: 100%;
            padding: 8px;
            margin-bottom: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .register-container input[type="submit"] {
            width: 100%;
            padding: 10px;
            background: #0078d7;
            color: #fff;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }
        .register-container input[type="submit"]:hover {
            background: #005fa3;
        }
        .login-link {
            text-align: center;
            margin-top: 15px;
        }
        .login-link a {
            color: #0078d7;
            text-decoration: none;
        }
        .login-link a:hover {
            text-decoration: underline;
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

<div class="register-container">
    <h2>Create Account</h2>
    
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
    
    <form action="register" method="post">
        <label for="username">Username *</label>
        <input type="text" id="username" name="username" required maxlength="30" 
               value="${param.username}">

        <label for="email">Email</label>
        <input type="email" id="email" name="email" maxlength="50" 
               value="${param.email}">

        <label for="password">Password * (minimum 6 characters)</label>
        <input type="password" id="password" name="password" required minlength="6">

        <label for="confirmPassword">Confirm Password *</label>
        <input type="password" id="confirmPassword" name="confirmPassword" required minlength="6">

        <input type="submit" value="Create Account">
    </form>
    
    <div class="login-link">
        Already have an account? <a href="login">Login here</a>
    </div>
</div>
</body>
</html>