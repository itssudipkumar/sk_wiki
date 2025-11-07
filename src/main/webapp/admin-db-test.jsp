<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Database Test - SK Wiki Admin</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/wiki-style.css">
    <style>
        .test-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 2rem;
        }
        
        .test-header {
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #007acc;
        }
        
        .test-result {
            background: white;
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }
        
        .status-success {
            color: #155724;
            background-color: #d4edda;
            border: 1px solid #c3e6cb;
            padding: 1rem;
            border-radius: 4px;
            margin-bottom: 1rem;
        }
        
        .status-error {
            color: #721c24;
            background-color: #f8d7da;
            border: 1px solid #f5c6cb;
            padding: 1rem;
            border-radius: 4px;
            margin-bottom: 1rem;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-top: 1rem;
        }
        
        .stat-card {
            background: #f8f9fa;
            padding: 1.5rem;
            border-radius: 8px;
            text-align: center;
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
        
        .setup-instructions {
            background: white;
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .instruction-step {
            margin-bottom: 1rem;
            padding: 1rem;
            background: #f8f9fa;
            border-radius: 4px;
            border-left: 4px solid #007acc;
        }
        
        .code-block {
            background: #2d3748;
            color: #e2e8f0;
            padding: 1rem;
            border-radius: 4px;
            overflow-x: auto;
            font-family: monospace;
            margin: 0.5rem 0;
        }
        
        .btn {
            padding: 0.75rem 1.5rem;
            border: none;
            border-radius: 4px;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            transition: all 0.3s;
        }
        
        .btn-primary {
            background-color: #007acc;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #005999;
        }
        
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        
        .btn-secondary:hover {
            background-color: #545b62;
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
                <a href="${pageContext.request.contextPath}/admin" class="active">Admin</a>
            </div>
        </div>
    </nav>

    <div class="test-container">
        <!-- Header -->
        <div class="test-header">
            <h1>Database Connection Test</h1>
            <p>Check if your database is properly configured and accessible.</p>
        </div>

        <!-- Test Results -->
        <div class="test-result">
            <h2>Connection Status</h2>
            
            <c:choose>
                <c:when test="${connectionSuccess}">
                    <div class="status-success">
                        ${connectionMessage}
                    </div>
                    
                    <h3>Database Statistics</h3>
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-number">${articleCount}</div>
                            <div class="stat-label">Articles in Database</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-number">${categoryCount}</div>
                            <div class="stat-label">Categories in Database</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-number">4</div>
                            <div class="stat-label">Admin Accounts Ready</div>
                        </div>
                    </div>
                    
                    <h3>📋 Available Admin Accounts</h3>
                    <div style="background: #f8f9fa; padding: 1rem; border-radius: 4px; margin: 1rem 0;">
                        <strong>Ready-to-use login credentials:</strong><br>
                        🔑 <strong>admin</strong> / password123<br>
                        🔑 <strong>skadmin</strong> / admin123<br>
                        🔑 <strong>editor1</strong> / password123<br>
                        🔑 <strong>author1</strong> / password123
                    </div>
                    
                    <p style="margin-top: 2rem;">
                        <strong>✅ Your database is working correctly!</strong><br>
                        You can now use all CRUD operations to manage your wiki content.
                    </p>
                    
                    <div style="margin-top: 1rem;">
                        <a href="${pageContext.request.contextPath}/login" class="btn btn-primary">
                            🔐 Test Admin Login
                        </a>
                        <a href="${pageContext.request.contextPath}/admin" class="btn btn-secondary">
                            📊 Admin Dashboard
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/articles" class="btn btn-secondary">
                            📝 Manage Articles
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="status-error">
                        ${connectionMessage}
                    </div>
                    
                    <p>
                        <strong>❌ Database connection failed.</strong><br>
                        Please follow the setup instructions below to configure your database.
                    </p>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Setup Instructions (shown if connection failed) -->
        <c:if test="${not connectionSuccess}">
            <div class="setup-instructions">
                <h2>Database Setup Instructions</h2>
                <p>Follow these steps to set up your MySQL database:</p>
                
                <div class="instruction-step">
                    <h4>Step 1: Start MySQL Server</h4>
                    <p>Make sure your MySQL server is running on your machine.</p>
                </div>
                
                <div class="instruction-step">
                    <h4>Step 2: Create Database</h4>
                    <p>Execute the SQL script to create the database and tables:</p>
                    <div class="code-block">
mysql -u root -p &lt; database-setup.sql
                    </div>
                    <p>Or open the <code>database-setup.sql</code> file in your MySQL client and execute it.</p>
                </div>
                
                <div class="instruction-step">
                    <h4>Step 3: Verify Database Configuration</h4>
                    <p>Check that your <code>DBUtil.java</code> has the correct connection settings:</p>
                    <div class="code-block">
URL: jdbc:mysql://localhost:3306/wiki_db
Username: root
Password: your_mysql_password
                    </div>
                </div>
                
                <div class="instruction-step">
                    <h4>Step 4: Test Connection</h4>
                    <p>Refresh this page to test the connection again.</p>
                    <a href="${pageContext.request.contextPath}/admin/db-test" class="btn btn-primary">
                        Test Connection Again
                    </a>
                </div>
            </div>
        </c:if>
    </div>

    <footer class="footer">
        <div class="footer-content">
            <p>&copy; 2025 SK Wiki. All rights reserved.</p>
            <p>Admin Panel - Database Test</p>
        </div>
    </footer>
</body>
</html>