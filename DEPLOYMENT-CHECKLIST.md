# Melbourne Polytechnic Wiki - Deployment Checklist

## Pre-Deployment Requirements

### ✅ Environment Setup
- [ ] Java 8 or higher installed
- [ ] Apache Tomcat 9 server installed and configured
- [ ] MySQL 8.0 server installed and running
- [ ] Maven build tool installed

### ✅ Database Configuration
- [ ] MySQL server is running on localhost:3306
- [ ] Database user has appropriate permissions
- [ ] Run `database-setup.sql` script successfully
- [ ] Verify test data is loaded (6 articles, 3 categories, 3 users)

### ✅ Application Configuration
- [ ] Update `DBUtil.java` with correct database credentials
- [ ] Verify `web.xml` servlet mappings are correct
- [ ] Check `pom.xml` dependencies are resolved

## Build Process

### ✅ Maven Build
```bash
mvn clean compile package
```

Expected output:
- [ ] BUILD SUCCESS message
- [ ] `target/wiki-app.war` file created
- [ ] No compilation errors

## Deployment Steps

### ✅ Tomcat Deployment
- [ ] Copy `wiki-app.war` to Tomcat `webapps` directory
- [ ] Start Tomcat server
- [ ] Verify deployment: Check `webapps/wiki-app` directory exists
- [ ] Check Tomcat logs for any errors

### ✅ Application Testing
Navigate to: `http://localhost:8080/wiki-app/`

#### Landing Page Tests
- [ ] Landing page loads correctly
- [ ] "Enter Wiki" button works
- [ ] "Admin Login" button navigates to login page
- [ ] Responsive design works on different screen sizes

#### Home Page Tests
- [ ] Navigation menu displays all options (Home, Articles, Categories, Admin)
- [ ] Latest 3 articles are displayed
- [ ] Search bar is functional
- [ ] Article cards show proper metadata (title, category, author, date)
- [ ] "Read More" links work

#### Articles Page Tests
- [ ] All articles listing displays
- [ ] Search functionality works
- [ ] Individual article view loads completely
- [ ] Breadcrumb navigation works
- [ ] Article content displays with proper formatting

#### Categories Page Tests
- [ ] All categories are listed
- [ ] Category descriptions display
- [ ] "View Articles" buttons work
- [ ] Category-specific article listings work

#### Search Functionality Tests
- [ ] Search by article title works
- [ ] Search by keywords works
- [ ] Search by content works
- [ ] Search results page displays correctly
- [ ] "No results" message displays for invalid searches

## Database Verification

### ✅ Data Integrity
Execute these queries to verify:

```sql
-- Check categories
SELECT COUNT(*) as category_count FROM categories;
-- Expected: 3

-- Check articles
SELECT COUNT(*) as article_count FROM articles;
-- Expected: 6

-- Check users
SELECT COUNT(*) as user_count FROM users;
-- Expected: 3

-- Verify foreign key relationships
SELECT a.title, c.name as category_name 
FROM articles a 
JOIN categories c ON a.category_id = c.category_id;
-- Expected: 6 rows with proper category names
```

## Performance Tests

### ✅ Page Load Times
- [ ] Home page loads in < 2 seconds
- [ ] Articles page loads in < 3 seconds
- [ ] Individual articles load in < 2 seconds
- [ ] Search results display in < 3 seconds

### ✅ Database Performance
- [ ] Search queries execute quickly
- [ ] Article listings load without delay
- [ ] No database connection errors in logs

## Security Verification

### ✅ Input Validation
- [ ] Search input handles special characters safely
- [ ] SQL injection protection verified
- [ ] XSS protection through JSTL escaping confirmed

### ✅ Password Security
- [ ] Test user passwords are properly hashed
- [ ] Login functionality works with bcrypt verification

## Browser Compatibility

### ✅ Cross-Browser Testing
- [ ] Chrome - All features work
- [ ] Firefox - All features work
- [ ] Edge - All features work
- [ ] Safari - All features work (if available)

### ✅ Mobile Responsiveness
- [ ] Mobile view (< 768px) displays correctly
- [ ] Tablet view (768px - 1024px) displays correctly
- [ ] Desktop view (> 1024px) displays correctly

## Error Handling

### ✅ Error Scenarios
- [ ] Invalid article ID returns 404 error
- [ ] Invalid category ID returns 404 error
- [ ] Database connection failure handled gracefully
- [ ] Empty search results display appropriate message

## Code Quality

### ✅ Code Review
- [ ] All Java classes have proper comments
- [ ] JSP pages have clean, readable markup
- [ ] CSS is well-organized and responsive
- [ ] No console errors in browser developer tools

## Documentation

### ✅ Required Files
- [ ] `README.md` with complete setup instructions
- [ ] `database-setup.sql` with test data
- [ ] Code comments throughout application
- [ ] This deployment checklist

## Final Verification

### ✅ Assessment Requirements
- [ ] Home page with navigation menu ✓
- [ ] Display latest 3 articles ✓
- [ ] All articles page with summaries ✓
- [ ] Individual article pages ✓
- [ ] Categories listing ✓
- [ ] Category-specific articles ✓
- [ ] Search functionality ✓
- [ ] Public access (no login required) ✓
- [ ] Admin login link ✓
- [ ] Responsive design ✓

### ✅ Technical Requirements
- [ ] Java servlet architecture ✓
- [ ] JSP for presentation layer ✓
- [ ] MySQL database integration ✓
- [ ] Maven build configuration ✓
- [ ] Proper MVC pattern implementation ✓
- [ ] Code comments for understanding ✓

## Sign-off

**Deployment completed by:** ________________

**Date:** ________________

**Version:** 1.0

**Notes:** ________________________________

_______________________________________

_______________________________________

**Approved by:** ________________

**Date:** ________________