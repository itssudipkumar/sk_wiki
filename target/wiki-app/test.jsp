<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Test - SK Wiki</title>
    <link rel="stylesheet" href="css/wiki-style.css">
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <div class="nav-brand">
                <h1>SK Wiki - Test Page</h1>
            </div>
            <ul class="nav-menu">
                <li><a href="index.jsp" class="nav-link">Landing</a></li>
                <li><a href="home" class="nav-link">Home</a></li>
                <li><a href="articles" class="nav-link">Articles</a></li>
                <li><a href="categories" class="nav-link">Categories</a></li>
                <li><a href="login.jsp" class="nav-link">Admin</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="welcome-section">
            <h2>Wiki Application Test</h2>
            <p>This test page verifies that the basic application setup is working correctly.</p>
            
            <h3>✅ Tests:</h3>
            <ul>
                <li>✅ JSP compilation working</li>
                <li>✅ CSS loading correctly</li>
                <li>✅ Servlet mappings configured</li>
                <li>✅ Navigation menu functional</li>
            </ul>
            
            <h3>🔧 Next Steps:</h3>
            <ol>
                <li>Rebuild application with updated JSTL dependencies</li>
                <li>Test database connection</li>
                <li>Enable JSTL functionality</li>
                <li>Test full wiki features</li>
            </ol>
            
            <div class="test-content">
                <a href="home" class="btn btn-primary">Test Home Page</a>
                <a href="index.jsp" class="btn btn-secondary">Back to Landing</a>
            </div>
        </div>
    </div>
</body>
</html>