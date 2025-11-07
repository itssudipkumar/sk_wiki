<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${isEdit ? 'Edit' : 'Create'} Article - SK Wiki Admin</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/wiki-style.css">
    <style>
        .admin-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 2rem;
        }
        
        .form-header {
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #007acc;
        }
        
        .form-container {
            background: white;
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: bold;
            color: #333;
        }
        
        .form-control {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }
        
        .form-control:focus {
            outline: none;
            border-color: #007acc;
            box-shadow: 0 0 0 2px rgba(0, 122, 204, 0.2);
        }
        
        .form-control-textarea {
            min-height: 200px;
            resize: vertical;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .form-control-content {
            min-height: 400px;
            font-family: monospace;
        }
        
        .form-actions {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
            padding-top: 1rem;
            border-top: 1px solid #e1e1e1;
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
        
        .alert {
            padding: 1rem;
            margin-bottom: 1rem;
            border: 1px solid transparent;
            border-radius: 4px;
        }
        
        .alert-error {
            color: #721c24;
            background-color: #f8d7da;
            border-color: #f5c6cb;
        }
        
        .required {
            color: #dc3545;
        }
        
        .form-help {
            font-size: 0.875rem;
            color: #6c757d;
            margin-top: 0.25rem;
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }
        
        @media (max-width: 768px) {
            .form-row {
                grid-template-columns: 1fr;
            }
            
            .form-actions {
                flex-direction: column;
            }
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
                <a href="${pageContext.request.contextPath}/admin/articles" class="active">Admin</a>
            </div>
        </div>
    </nav>

    <div class="admin-container">
        <!-- Error Messages -->
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">
                ${errorMessage}
            </div>
        </c:if>

        <!-- Header -->
        <div class="form-header">
            <h1>${isEdit ? 'Edit Article' : 'Create New Article'}</h1>
            <p>Fill in the form below to ${isEdit ? 'update the' : 'create a new'} article.</p>
        </div>

        <!-- Form -->
        <div class="form-container">
            <form method="post" action="${pageContext.request.contextPath}/admin/articles">
                <input type="hidden" name="action" value="${isEdit ? 'update' : 'create'}">
                <c:if test="${isEdit}">
                    <input type="hidden" name="articleId" value="${article.articleId}">
                </c:if>

                <!-- Title -->
                <div class="form-group">
                    <label for="title" class="form-label">
                        Title <span class="required">*</span>
                    </label>
                    <input type="text" 
                           id="title" 
                           name="title" 
                           class="form-control"
                           value="${isEdit ? article.title : ''}"
                           placeholder="Enter article title"
                           required>
                    <div class="form-help">Choose a clear, descriptive title for your article</div>
                </div>

                <!-- Summary -->
                <div class="form-group">
                    <label for="summary" class="form-label">
                        Summary <span class="required">*</span>
                    </label>
                    <textarea id="summary" 
                              name="summary" 
                              class="form-control form-control-textarea"
                              placeholder="Enter a brief summary of the article"
                              required>${isEdit ? article.summary : ''}</textarea>
                    <div class="form-help">Write a compelling summary that describes what readers will learn</div>
                </div>

                <!-- Category and Author Row -->
                <div class="form-row">
                    <div class="form-group">
                        <label for="categoryId" class="form-label">
                            Category <span class="required">*</span>
                        </label>
                        <select id="categoryId" name="categoryId" class="form-control" required>
                            <option value="">Select a category</option>
                            <c:forEach var="category" items="${categories}">
                                <option value="${category.categoryId}" 
                                        ${isEdit && article.categoryId == category.categoryId ? 'selected' : ''}>
                                    ${category.name}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="author" class="form-label">
                            Author <span class="required">*</span>
                        </label>
                        <input type="text" 
                               id="author" 
                               name="author" 
                               class="form-control"
                               value="${isEdit ? article.author : ''}"
                               placeholder="Enter author name"
                               required>
                    </div>
                </div>

                <!-- Keywords -->
                <div class="form-group">
                    <label for="keywords" class="form-label">Keywords</label>
                    <input type="text" 
                           id="keywords" 
                           name="keywords" 
                           class="form-control"
                           value="${isEdit ? article.keywords : ''}"
                           placeholder="Enter keywords separated by commas">
                    <div class="form-help">Add relevant keywords to help users find this article (optional)</div>
                </div>

                <!-- Content -->
                <div class="form-group">
                    <label for="content" class="form-label">
                        Content <span class="required">*</span>
                    </label>
                    <textarea id="content" 
                              name="content" 
                              class="form-control form-control-content"
                              placeholder="Enter the full article content. You can use HTML tags for formatting."
                              required>${isEdit ? article.content : ''}</textarea>
                    <div class="form-help">
                        Write your article content here. You can use HTML tags like &lt;h2&gt;, &lt;h3&gt;, &lt;p&gt;, &lt;ul&gt;, &lt;li&gt;, &lt;strong&gt;, &lt;em&gt;, etc.
                    </div>
                </div>

                <!-- Form Actions -->
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        ${isEdit ? 'Update Article' : 'Create Article'}
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/articles" class="btn btn-secondary">
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>

    <footer class="footer">
        <div class="footer-content">
            <p>&copy; 2025 SK Wiki. All rights reserved.</p>
            <p>Admin Panel - ${isEdit ? 'Edit' : 'Create'} Article</p>
        </div>
    </footer>

    <script>
        // Auto-resize textarea
        function autoResize(textarea) {
            textarea.style.height = 'auto';
            textarea.style.height = textarea.scrollHeight + 'px';
        }

        // Initialize auto-resize for content textarea
        document.addEventListener('DOMContentLoaded', function() {
            const contentTextarea = document.getElementById('content');
            if (contentTextarea) {
                contentTextarea.addEventListener('input', function() {
                    autoResize(this);
                });
                
                // Initial resize
                autoResize(contentTextarea);
            }
        });

        // Form validation
        document.querySelector('form').addEventListener('submit', function(e) {
            const title = document.getElementById('title').value.trim();
            const summary = document.getElementById('summary').value.trim();
            const content = document.getElementById('content').value.trim();
            const categoryId = document.getElementById('categoryId').value;
            const author = document.getElementById('author').value.trim();

            if (!title || !summary || !content || !categoryId || !author) {
                e.preventDefault();
                alert('Please fill in all required fields.');
                return false;
            }

            if (title.length > 255) {
                e.preventDefault();
                alert('Title must be less than 255 characters.');
                return false;
            }

            if (summary.length > 500) {
                e.preventDefault();
                alert('Summary should be concise (less than 500 characters).');
                return false;
            }

            return true;
        });
    </script>
</body>
</html>