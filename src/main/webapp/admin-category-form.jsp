<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${isEdit ? 'Edit' : 'Create'} Category - SK Wiki Admin</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/wiki-style.css">
    <style>
        .admin-container {
            max-width: 600px;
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
            min-height: 150px;
            resize: vertical;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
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
        
        .character-count {
            font-size: 0.75rem;
            color: #6c757d;
            text-align: right;
            margin-top: 0.25rem;
        }
        
        .character-count.warning {
            color: #ffc107;
        }
        
        .character-count.error {
            color: #dc3545;
        }
        
        @media (max-width: 768px) {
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
                <a href="${pageContext.request.contextPath}/admin/categories" class="active">Admin</a>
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
            <h1>${isEdit ? 'Edit Category' : 'Create New Category'}</h1>
            <p>Fill in the form below to ${isEdit ? 'update the' : 'create a new'} category.</p>
        </div>

        <!-- Form -->
        <div class="form-container">
            <form method="post" action="${pageContext.request.contextPath}/admin/categories">
                <input type="hidden" name="action" value="${isEdit ? 'update' : 'create'}">
                <c:if test="${isEdit}">
                    <input type="hidden" name="categoryId" value="${category.categoryId}">
                </c:if>

                <!-- Name -->
                <div class="form-group">
                    <label for="name" class="form-label">
                        Category Name <span class="required">*</span>
                    </label>
                    <input type="text" 
                           id="name" 
                           name="name" 
                           class="form-control"
                           value="${isEdit ? category.name : ''}"
                           placeholder="Enter category name"
                           maxlength="100"
                           required>
                    <div class="form-help">Choose a clear, descriptive name for the category</div>
                    <div class="character-count" id="nameCount">
                        <span id="nameLength">${isEdit ? category.name.length() : 0}</span>/100 characters
                    </div>
                </div>

                <!-- Description -->
                <div class="form-group">
                    <label for="description" class="form-label">Description</label>
                    <textarea id="description" 
                              name="description" 
                              class="form-control form-control-textarea"
                              placeholder="Enter a description for this category (optional)"
                              maxlength="1000">${isEdit ? category.description : ''}</textarea>
                    <div class="form-help">Provide a helpful description of what types of articles belong in this category</div>
                    <div class="character-count" id="descriptionCount">
                        <span id="descriptionLength">${isEdit && not empty category.description ? category.description.length() : 0}</span>/1000 characters
                    </div>
                </div>

                <!-- Form Actions -->
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        ${isEdit ? 'Update Category' : 'Create Category'}
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-secondary">
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>

    <footer class="footer">
        <div class="footer-content">
            <p>&copy; 2025 SK Wiki. All rights reserved.</p>
            <p>Admin Panel - ${isEdit ? 'Edit' : 'Create'} Category</p>
        </div>
    </footer>

    <script>
        // Character counting functionality
        function updateCharacterCount(input, countElement, maxLength) {
            const currentLength = input.value.length;
            const lengthSpan = countElement.querySelector('span');
            lengthSpan.textContent = currentLength;
            
            // Update styling based on character count
            countElement.classList.remove('warning', 'error');
            if (currentLength > maxLength * 0.9) {
                countElement.classList.add('warning');
            }
            if (currentLength >= maxLength) {
                countElement.classList.add('error');
            }
        }

        document.addEventListener('DOMContentLoaded', function() {
            const nameInput = document.getElementById('name');
            const descriptionInput = document.getElementById('description');
            const nameCount = document.getElementById('nameCount');
            const descriptionCount = document.getElementById('descriptionCount');

            // Name character counting
            nameInput.addEventListener('input', function() {
                updateCharacterCount(this, nameCount, 100);
            });

            // Description character counting
            descriptionInput.addEventListener('input', function() {
                updateCharacterCount(this, descriptionCount, 1000);
            });

            // Initialize character counts
            updateCharacterCount(nameInput, nameCount, 100);
            updateCharacterCount(descriptionInput, descriptionCount, 1000);
        });

        // Form validation
        document.querySelector('form').addEventListener('submit', function(e) {
            const name = document.getElementById('name').value.trim();
            const description = document.getElementById('description').value.trim();

            if (!name) {
                e.preventDefault();
                alert('Category name is required.');
                return false;
            }

            if (name.length > 100) {
                e.preventDefault();
                alert('Category name must be less than 100 characters.');
                return false;
            }

            if (description.length > 1000) {
                e.preventDefault();
                alert('Description must be less than 1000 characters.');
                return false;
            }

            return true;
        });
    </script>
</body>
</html>