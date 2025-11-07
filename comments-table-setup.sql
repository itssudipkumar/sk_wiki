-- Create comments table for article comments
CREATE TABLE IF NOT EXISTS comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    article_id INT NOT NULL,
    commenter_name VARCHAR(100) NOT NULL,
    comment_text TEXT NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (article_id) REFERENCES articles(article_id) ON DELETE CASCADE,
    INDEX idx_article_id (article_id),
    INDEX idx_created_date (created_date)
);

-- Add some sample comments (optional)
-- INSERT INTO comments (article_id, commenter_name, comment_text) VALUES
-- (1, 'John Doe', 'Great article! Very informative and well-written.'),
-- (1, 'Jane Smith', 'Thanks for sharing this knowledge. It helped me understand the topic better.'),
-- (2, 'Mike Johnson', 'Excellent explanation. Looking forward to more articles like this.');