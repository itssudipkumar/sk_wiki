<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:choose><c:when test="${article != null}">Edit Article</c:when><c:otherwise>Create New Article</c:otherwise></c:choose> - SK Wiki</title>
    <link rel="stylesheet" href="../css/wiki-style.css">
    <style>
        .form-container {
            max-width: 800px;
            margin: 40px auto;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            padding: 40px;
        }
        .form-header {
            text-align: center;
            margin-bottom: 40px;
        }
        .form-header h2 {
            color: #2c3e50;
            margin-bottom: 10px;
            font-size: 2.2em;
        }
        .form-header p {
            color: #7f8c8d;
            font-size: 1.1em;
        }
        .form-group {
            margin-bottom: 25px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #2c3e50;
            font-weight: 600;
        }
        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e1e8ed;
            border-radius: 8px;
            font-size: 16px;
            transition: border-color 0.3s ease;
            box-sizing: border-box;
        }
        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }
        .form-group textarea {
            height: 120px;
            resize: vertical;
        }
        .content-textarea {
            height: 300px !important;
        }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        .btn-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 40px;
        }
        .btn {
            padding: 14px 32px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            transition: all 0.3s ease;
        }
        .btn-primary {
            background: #3498db;
            color: white;
        }
        .btn-primary:hover {
            background: #2980b9;
            transform: translateY(-2px);
        }
        .btn-secondary {
            background: #95a5a6;
            color: white;
        }
        .btn-secondary:hover {
            background: #7f8c8d;
            transform: translateY(-2px);
        }
        .alert {
            padding: 15px;
            margin-bottom: 25px;
            border-radius: 8px;
            font-weight: 500;
        }
        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        .back-link {
            display: inline-block;
            margin-bottom: 30px;
            color: #3498db;
            text-decoration: none;
            font-weight: 500;
            font-size: 1.1em;
        }
        .back-link:hover {
            text-decoration: underline;
        }
        .required {
            color: #e74c3c;
        }
        .form-help {
            font-size: 0.9em;
            color: #7f8c8d;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Back Link -->
        <a href="${pageContext.request.contextPath}/user/articles" class="back-link">← Back to My Articles</a>

        <!-- Form Container -->
        <div class="form-container">
            <!-- Form Header -->
            <div class="form-header">
                <h2>
                    <c:choose>
                        <c:when test="${article != null}">
                            ✏️ Edit Article
                        </c:when>
                        <c:otherwise>
                            📝 Create New Article
                        </c:otherwise>
                    </c:choose>
                </h2>
                <p>Share your knowledge with the wiki community</p>
            </div>

            <!-- Error Messages -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-error">
                    ${errorMessage}
                </div>
            </c:if>

            <!-- Article Form -->
            <form method="post" action="${pageContext.request.contextPath}/user/articles">
                <c:choose>
                    <c:when test="${article != null}">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" value="${article.articleId}">
                    </c:when>
                    <c:otherwise>
                        <input type="hidden" name="action" value="save">
                    </c:otherwise>
                </c:choose>

                <!-- Title -->
                <div class="form-group">
                    <label for="title">Article Title <span class="required">*</span></label>
                    <input type="text" id="title" name="title" 
                           value="<c:out value='${article.title}'/>" 
                           placeholder="Enter a descriptive title for your article" 
                           maxlength="200" required>
                    <div class="form-help">Choose a clear, descriptive title that explains what your article is about.</div>
                </div>

                <!-- Category and Keywords Row -->
                <div class="form-row">
                    <div class="form-group">
                        <label for="categoryId">Category <span class="required">*</span></label>
                        <select id="categoryId" name="categoryId" required>
                            <option value="">Select a category</option>
                            <c:forEach items="${categories}" var="category">
                                <option value="${category.categoryId}" 
                                        <c:if test="${article.categoryId == category.categoryId}">selected</c:if>>
                                    <c:out value="${category.name}"/>
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="keywords">Keywords</label>
                        <input type="text" id="keywords" name="keywords" 
                               value="<c:out value='${article.keywords}'/>" 
                               placeholder="programming, java, tutorial">
                        <div class="form-help">Comma-separated keywords to help others find your article.</div>
                    </div>
                </div>

                <!-- Summary -->
                <div class="form-group">
                    <label for="summary">Summary</label>
                    <textarea id="summary" name="summary" 
                              placeholder="Write a brief summary of your article..."
                              maxlength="500"><c:out value="${article.summary}"/></textarea>
                    <div class="form-help">A short description that will appear in article listings.</div>
                </div>

                <!-- Content -->
                <div class="form-group">
                    <label for="content">Article Content <span class="required">*</span></label>
                    <textarea id="content" name="content" class="content-textarea"
                              placeholder="Write your article content here..."
                              required><c:out value="${article.content}"/></textarea>
                    <div class="form-help">The main content of your article. You can use basic HTML formatting if needed.</div>
                </div>

                <!-- Buttons -->
                <div class="btn-group">
                    <button type="submit" class="btn btn-primary">
                        <c:choose>
                            <c:when test="${article != null}">
                                💾 Update Article
                            </c:when>
                            <c:otherwise>
                                📄 Create Article
                            </c:otherwise>
                        </c:choose>
                    </button>
                    <a href="${pageContext.request.contextPath}/user/articles" class="btn btn-secondary">
                        ❌ Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-content">
            <p>&copy; 2025 SK Wiki. Built for BIT235 - Object Oriented Programming.</p>
        </div>
    </footer>

    <script>
        // Auto-resize textarea based on content
        document.addEventListener('DOMContentLoaded', function() {
            const textarea = document.getElementById('content');
            
            function autoResize() {
                textarea.style.height = 'auto';
                textarea.style.height = Math.max(300, textarea.scrollHeight) + 'px';
            }
            
            textarea.addEventListener('input', autoResize);
            autoResize(); // Initial resize
        });
    </script>
</body>
</html>