# Security Authorization Fixes - CRUD Operations

## Issues Fixed

### 1. **Unauthorized Article Access** ❌ → ✅
**Problem**: Regular users could edit and delete ANY article, not just their own articles.
**Solution**: Implemented proper authorization checks to ensure users can only modify their own content.

### 2. **Missing Ownership Validation** ❌ → ✅
**Problem**: No validation to check if a user owns an article before allowing edit/delete operations.
**Solution**: Added database-level ownership validation methods and server-side authorization checks.

## Security Enhancements Implemented

### Backend Security (ArticleDAO.java)
```java
// NEW METHODS ADDED:

// Get articles by specific author only
public List<Article> getArticlesByAuthor(String author)

// Check if user owns a specific article
public boolean isArticleOwner(int articleId, String username)
```

### Authorization Logic (UserArticleServlet.java)
```java
// BEFORE: No authorization checks
if (articleDAO.deleteArticle(articleId)) { ... }

// AFTER: Proper authorization
if (isAdmin || articleDAO.isArticleOwner(articleId, username)) {
    if (articleDAO.deleteArticle(articleId)) { ... }
} else {
    request.setAttribute("errorMessage", "You can only delete articles that you created.");
}
```

## User Permission Matrix

| User Type | Own Articles | Other's Articles | All Articles |
|-----------|--------------|------------------|--------------|
| **Guest** | ❌ No Access | 👁️ Read Only | 👁️ Read Only |
| **Regular User** | ✅ Full CRUD | 👁️ Read Only | 👁️ Read Only |
| **Admin** | ✅ Full CRUD | ✅ Full CRUD | ✅ Full CRUD |

## Feature-Level Security

### 1. **Article Listing** (`/user/articles`)
- **Before**: Showed ALL articles with edit/delete buttons for everyone
- **After**: Shows ONLY user's own articles with appropriate buttons

### 2. **Article Editing** (`/user/articles?action=edit&id=X`)
- **Before**: Any logged-in user could edit any article
- **After**: Only article owner or admin can edit

### 3. **Article Deletion** (`/user/articles?action=delete&id=X`)
- **Before**: Any logged-in user could delete any article
- **After**: Only article owner or admin can delete

### 4. **Browse All Articles** (`/articles`)
- **Before**: Edit/Delete buttons showed for all articles
- **After**: Edit/Delete buttons only show for user's own articles or admin

## UI/UX Security Indicators

### Navigation Bar
- **Logged Out**: Shows Login option
- **Regular User**: Shows "My Articles" + Username
- **Admin**: Shows "My Articles" + "Admin" + Username

### Article Cards
```jsp
<!-- Only show edit/delete for owned articles or admin -->
<c:if test="${article.author == sessionScope.username or sessionScope.isAdmin}">
    <a href="...?action=edit&id=${article.articleId}">Edit</a>
    <a href="...?action=delete&id=${article.articleId}">Delete</a>
</c:if>
```

## Server-Side Validation

### Session Validation
```java
// Every CRUD operation checks login status
HttpSession session = request.getSession(false);
if (session == null || !session.getAttribute("isLoggedIn")) {
    response.sendRedirect("/login");
    return;
}
```

### Ownership Validation
```java
// Before allowing edit/delete operations
if (!isAdmin && !articleDAO.isArticleOwner(articleId, username)) {
    request.setAttribute("errorMessage", "You can only edit articles that you created.");
    response.sendRedirect("/user/articles");
    return;
}
```

## Security Testing Scenarios

### ✅ **Test Case 1: Regular User Accessing Own Articles**
1. Login as regular user
2. Navigate to "My Articles"
3. Should see only articles created by that user
4. Should see Edit/Delete buttons for all displayed articles

### ✅ **Test Case 2: Regular User Accessing Other's Articles**
1. Login as regular user
2. Navigate to "Articles" (browse all)
3. Should see all articles but only Edit/Delete buttons for own articles
4. Attempting to access `/user/articles?action=edit&id=OTHER_USER_ARTICLE` should be denied

### ✅ **Test Case 3: Admin Access**
1. Login as admin user
2. Should see Edit/Delete buttons for ALL articles
3. Should be able to modify any article

### ✅ **Test Case 4: URL Tampering Protection**
- Direct URL access to edit other's articles: **BLOCKED**
- Direct URL access to delete other's articles: **BLOCKED**
- Error messages displayed to user explaining restrictions

## Error Handling

### User-Friendly Messages
- **Unauthorized Edit**: "You can only edit articles that you created."
- **Unauthorized Delete**: "You can only delete articles that you created."
- **Invalid Article ID**: "Article not found or invalid ID."

### Graceful Degradation
- Failed operations redirect back to article list
- Success/error messages displayed clearly
- No sensitive information exposed in error messages

## Database Security

### Parameterized Queries
```java
// Prevents SQL injection
String sql = "SELECT COUNT(*) FROM articles WHERE article_id = ? AND author = ?";
stmt.setInt(1, articleId);
stmt.setString(2, username);
```

### Data Integrity
- Author field automatically set from session (cannot be spoofed)
- Article ownership verified at database level
- No client-side data trusted for authorization decisions

## Conclusion

The security fixes ensure that:
1. **Users can only modify their own content** (principle of least privilege)
2. **Admins have full access** (role-based permissions)
3. **All operations are properly authorized** (defense in depth)
4. **UI reflects actual permissions** (consistent security model)
5. **Database operations are protected** (SQL injection prevention)

The application now follows security best practices for multi-user content management systems.