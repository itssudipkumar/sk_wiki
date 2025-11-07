package edu.mp.wiki.controller;

import edu.mp.wiki.model.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.ResultSet;
import java.sql.Statement;

/**
 * Servlet to test database connectivity and table structure
 */
public class DatabaseCommentTestServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        out.println("<!DOCTYPE html>");
        out.println("<html><head><title>Database Comment Test</title></head><body>");
        out.println("<h2>Database Comment System Test</h2>");
        
        try (Connection conn = DBUtil.getConnection()) {
            out.println("<h3>✅ Database Connection: SUCCESS</h3>");
            
            // Check if comments table exists
            DatabaseMetaData metaData = conn.getMetaData();
            ResultSet tables = metaData.getTables(null, null, "comments", null);
            
            if (tables.next()) {
                out.println("<h3>✅ Comments Table: EXISTS</h3>");
                
                // Show table structure
                out.println("<h4>Table Structure:</h4>");
                out.println("<table border='1' style='border-collapse: collapse;'>");
                out.println("<tr><th>Column</th><th>Type</th><th>Null</th><th>Key</th></tr>");
                
                ResultSet columns = metaData.getColumns(null, null, "comments", null);
                while (columns.next()) {
                    String columnName = columns.getString("COLUMN_NAME");
                    String dataType = columns.getString("TYPE_NAME");
                    String nullable = columns.getString("IS_NULLABLE");
                    String columnKey = columns.getString("COLUMN_KEY");
                    
                    out.println("<tr>");
                    out.println("<td>" + columnName + "</td>");
                    out.println("<td>" + dataType + "</td>");
                    out.println("<td>" + nullable + "</td>");
                    out.println("<td>" + (columnKey != null ? columnKey : "") + "</td>");
                    out.println("</tr>");
                }
                out.println("</table>");
                
                // Check for existing comments
                Statement stmt = conn.createStatement();
                ResultSet countResult = stmt.executeQuery("SELECT COUNT(*) as count FROM comments");
                if (countResult.next()) {
                    int commentCount = countResult.getInt("count");
                    out.println("<h4>Existing Comments: " + commentCount + "</h4>");
                }
                
                // Test insert capability
                out.println("<h4>Testing Comment Insert:</h4>");
                try {
                    String testInsert = "INSERT INTO comments (article_id, commenter_name, comment_text) VALUES (1, 'Test User', 'Test Comment - " + System.currentTimeMillis() + "')";
                    int result = stmt.executeUpdate(testInsert);
                    if (result > 0) {
                        out.println("✅ Test comment inserted successfully<br>");
                        
                        // Clean up test comment
                        stmt.executeUpdate("DELETE FROM comments WHERE commenter_name = 'Test User' AND comment_text LIKE 'Test Comment%'");
                        out.println("✅ Test comment cleaned up<br>");
                    }
                } catch (Exception e) {
                    out.println("❌ Insert test failed: " + e.getMessage() + "<br>");
                }
                
            } else {
                out.println("<h3>❌ Comments Table: DOES NOT EXIST</h3>");
                out.println("<p>You need to run the comments-table-setup.sql script!</p>");
                
                // Show the SQL to create the table
                out.println("<h4>Run this SQL to create the table:</h4>");
                out.println("<pre>");
                out.println("CREATE TABLE IF NOT EXISTS comments (");
                out.println("    comment_id INT AUTO_INCREMENT PRIMARY KEY,");
                out.println("    article_id INT NOT NULL,");
                out.println("    commenter_name VARCHAR(100) NOT NULL,");
                out.println("    comment_text TEXT NOT NULL,");
                out.println("    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,");
                out.println("    FOREIGN KEY (article_id) REFERENCES articles(article_id) ON DELETE CASCADE,");
                out.println("    INDEX idx_article_id (article_id),");
                out.println("    INDEX idx_created_date (created_date)");
                out.println(");");
                out.println("</pre>");
            }
            
            // Test articles table for foreign key compatibility
            out.println("<h3>Articles Table Check:</h3>");
            ResultSet articleTables = metaData.getTables(null, null, "articles", null);
            if (articleTables.next()) {
                out.println("✅ Articles table exists<br>");
                
                Statement stmt = conn.createStatement();
                ResultSet articleCount = stmt.executeQuery("SELECT COUNT(*) as count FROM articles");
                if (articleCount.next()) {
                    out.println("📄 Total articles: " + articleCount.getInt("count") + "<br>");
                }
            } else {
                out.println("❌ Articles table missing - this will cause foreign key issues<br>");
            }
            
        } catch (Exception e) {
            out.println("<h3>❌ Database Connection: FAILED</h3>");
            out.println("<p>Error: " + e.getMessage() + "</p>");
            e.printStackTrace(out);
        }
        
        out.println("<br><a href='/wiki-app/home'>← Back to Home</a>");
        out.println("</body></html>");
    }
}