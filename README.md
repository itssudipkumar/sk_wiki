# Melbourne Polytechnic Wiki Application

A collaborative knowledge base web application built with Java, JSP, and MySQL for BIT235 - Object Oriented Programming, Assessment 2 Part 2.

## Features

### 🏠 Home Page
- **Navigation Menu**: Home, Articles, Categories, Admin
- **Latest Articles**: Displays the 3 most recent articles
- **Search Functionality**: Search articles by keywords
- **Responsive Design**: Works on all device sizes

### 📖 Articles
- **Browse All Articles**: View complete collection with summaries
- **Individual Article View**: Full article content with metadata
- **Search Articles**: Keyword-based search across title, content, and keywords
- **Category Organization**: Articles organized by topic

### 📂 Categories
- **Category Listing**: Browse all available categories
- **Category-Specific Articles**: View articles within each category
- **Category Descriptions**: Detailed information about each topic area

### 🔍 Search Features
- **Keyword Search**: Search across article titles, content, and keywords
- **Search Results**: Dedicated results page with highlighting
- **Search from Any Page**: Consistent search bar throughout the site

## Technology Stack

- **Backend**: Java 8, JSP, Servlets
- **Frontend**: HTML5, CSS3, JavaScript, JSTL
- **Database**: MySQL 8.0
- **Server**: Apache Tomcat
- **Build Tool**: Maven
- **Dependencies**: 
  - MySQL Connector/J
  - JSTL
  - JBcrypt (password hashing)

## Database Schema

### Categories Table
```sql
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Articles Table
```sql
CREATE TABLE articles (
    article_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    summary TEXT NOT NULL,
    category_id INT NOT NULL,
    keywords VARCHAR(500),
    author VARCHAR(50) NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
```

### Users Table (from Part 1)
```sql
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

## Setup Instructions

### Prerequisites
- Java 8 or higher
- MySQL 8.0
- Apache Tomcat 9
- Maven
- IDE (Eclipse, IntelliJ IDEA, or VS Code)

### Database Setup
1. Install and start MySQL server
2. Run the database setup script:
   ```bash
   mysql -u root -p < database-setup.sql
   ```
3. Update database credentials in `src/main/java/edu/mp/wiki/model/DBUtil.java`:
   ```java
   private static final String URL = "jdbc:mysql://localhost:3306/wiki_db";
   private static final String USER = "root";
   private static final String PASSWORD = "your_password";
   ```

### Application Setup
1. Clone or download the project
2. Import into your IDE as a Maven project
3. Build the project:
   ```bash
   mvn clean compile
   ```
4. Deploy to Tomcat server
5. Access the application at: `http://localhost:8080/wiki-app/`

## Project Structure

```
wiki-app/
├── src/
│   └── main/
│       ├── java/
│       │   └── edu/mp/wiki/
│       │       ├── controller/
│       │       │   ├── ArticleServlet.java
│       │       │   ├── CategoryServlet.java
│       │       │   ├── LoginServlet.java
│       │       │   ├── RegisterServlet.java
│       │       │   └── WikiHomeServlet.java
│       │       ├── dao/
│       │       │   ├── ArticleDAO.java
│       │       │   ├── CategoryDAO.java
│       │       │   └── UserDAO.java
│       │       └── model/
│       │           ├── Article.java
│       │           ├── Category.java
│       │           ├── DBUtil.java
│       │           └── User.java
│       └── webapp/
│           ├── css/
│           │   └── wiki-style.css
│           ├── article-view.jsp
│           ├── articles.jsp
│           ├── categories.jsp
│           ├── category-articles.jsp
│           ├── home.jsp
│           ├── index.jsp
│           ├── login.jsp
│           ├── register.jsp
│           └── web.xml
├── database-setup.sql
├── pom.xml
└── README.md
```

## Usage

### Navigation
- **Home**: Main landing page with latest articles
- **Articles**: Browse all articles with search functionality
- **Categories**: Explore articles by topic
- **Admin**: Access login for administrative functions

### Search
- Use the search bar on any page
- Search works across article titles, content, and keywords
- Results show relevance and context

### Viewing Articles
- Click "Read More" on any article summary
- Individual articles show full content with metadata
- Navigation breadcrumbs help users understand their location

## Test Data

The application includes sample data in three categories:

### 1. Computer Science
- Introduction to Object-Oriented Programming
- Data Structures and Algorithms Fundamentals

### 2. Information Technology
- Network Security Best Practices
- Cloud Computing Infrastructure Management

### 3. Web Development
- Modern JavaScript Frameworks Comparison
- Responsive Web Design Principles

### Test Users
- **Username**: admin, **Password**: password123
- **Username**: editor1, **Password**: password123
- **Username**: author1, **Password**: password123

## Key Features Implemented

### Assessment Requirements Met
✅ **Home Page**
- Menu with Home/Articles/Categories/Admin options
- Wiki title display
- Latest 3 articles ordered by date
- Navigation functionality

✅ **Articles Management**
- Display all articles with summaries
- Individual article pages with full content
- "Read More" functionality
- Search by keywords

✅ **Categories**
- Category listing
- Articles organized by categories
- Category-specific article views

✅ **Search Functionality**
- Keyword-based search
- Search across title, content, and keywords
- Search results page

✅ **Public Access**
- No login required for viewing
- Open access to all content
- Admin login for management

### Technical Implementation
- **Model-View-Controller (MVC)** architecture
- **Data Access Object (DAO)** pattern
- **Responsive design** for all devices
- **Security**: Password hashing with BCrypt
- **Code comments** throughout for clarity
- **Error handling** and validation

## Development Notes

### Code Quality
- Comprehensive comments explaining functionality
- Consistent naming conventions
- Proper exception handling
- Responsive CSS design
- Clean separation of concerns

### Security Considerations
- SQL injection prevention using prepared statements
- XSS protection with JSTL escaping
- Password hashing with BCrypt
- Input validation and sanitization

### Performance Features
- Database indexing for search performance
- Efficient SQL queries with JOINs
- CSS optimization for fast loading
- Image optimization guidelines

## Future Enhancements (Part 3)
- Article editing functionality for admins
- Comment system for articles
- User management interface
- Article version control
- Enhanced search with filters
- Rich text editor for content creation

## Author
Created for BIT235 - Object Oriented Programming, Melbourne Polytechnic
Assessment 2, Part 2 - Front-end User Interface

## License
Educational use only - Melbourne Polytechnic BIT235 Assessment