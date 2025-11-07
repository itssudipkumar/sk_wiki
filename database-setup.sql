-- Melbourne Polytechnic Wiki Database Setup Script
-- This script creates the necessary tables and populates them with test data

-- Create the wiki database if it doesn't exist
CREATE DATABASE IF NOT EXISTS wiki_db;
USE wiki_db;

-- Drop existing tables to avoid conflicts (for development)
DROP TABLE IF EXISTS articles;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

-- Create users table (from Part 1)
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create categories table
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create articles table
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

-- Insert test users (with bcrypt hashed passwords)
-- Admin Credentials for Testing:
-- Username: admin     | Password: password123
-- Username: skadmin   | Password: admin123  
-- Username: editor1   | Password: password123
-- Username: author1   | Password: password123
INSERT INTO users (username, password) VALUES 
('admin', '$2a$10$rqwJXm.5Z8hQ8dJ1ZKnq2OwW8sK3.yBqOyA8DlNxLbF6D.fO2ZBKS'),          -- password123
('skadmin', '$2a$10$N.xOPBLQYhb0JdPfuF3O2OT2Z8Kj2w5LBGb7iOdJfP9kQhF8nU2yW'),        -- admin123
('editor1', '$2a$10$rqwJXm.5Z8hQ8dJ1ZKnq2OwW8sK3.yBqOyA8DlNxLbF6D.fO2ZBKS'),        -- password123
('author1', '$2a$10$rqwJXm.5Z8hQ8dJ1ZKnq2OwW8sK3.yBqOyA8DlNxLbF6D.fO2ZBKS');        -- password123

-- Insert test categories
INSERT INTO categories (name, description) VALUES 
('Computer Science', 'Articles related to computer science, programming, algorithms, and software development'),
('Information Technology', 'Articles covering IT infrastructure, networking, cybersecurity, and system administration'),
('Web Development', 'Resources and guides for web development, including HTML, CSS, JavaScript, and modern frameworks');

-- Insert test articles
INSERT INTO articles (title, content, summary, category_id, keywords, author, created_date) VALUES 

-- Computer Science Articles
('Introduction to Object-Oriented Programming', 
'<h2>What is Object-Oriented Programming?</h2>
<p>Object-Oriented Programming (OOP) is a programming paradigm that uses objects and classes to organize code. It''s based on several key principles that help create maintainable, reusable, and scalable software.</p>

<h3>Core Principles of OOP</h3>
<ul>
<li><strong>Encapsulation:</strong> Bundling data and methods that operate on that data within a single unit (class)</li>
<li><strong>Inheritance:</strong> Creating new classes based on existing classes, inheriting their properties and methods</li>
<li><strong>Polymorphism:</strong> The ability of different classes to be treated as instances of the same type through inheritance</li>
<li><strong>Abstraction:</strong> Hiding complex implementation details while exposing only necessary functionality</li>
</ul>

<h3>Benefits of OOP</h3>
<p>Object-oriented programming offers several advantages:</p>
<ul>
<li>Code reusability through inheritance and composition</li>
<li>Better organization and structure</li>
<li>Easier maintenance and debugging</li>
<li>Enhanced security through encapsulation</li>
<li>Scalability for large applications</li>
</ul>

<blockquote>
"Object-oriented programming is a method of implementation in which programs are organized as cooperative collections of objects, each of which represents an instance of some class, and whose classes are all members of a hierarchy of classes united via inheritance relationships." - Grady Booch
</blockquote>

<h3>Common OOP Languages</h3>
<p>Many popular programming languages support object-oriented programming:</p>
<ul>
<li>Java</li>
<li>C++</li>
<li>C#</li>
<li>Python</li>
<li>JavaScript</li>
<li>Ruby</li>
</ul>',
'A comprehensive introduction to Object-Oriented Programming concepts, covering the four main principles (encapsulation, inheritance, polymorphism, and abstraction) and their benefits in software development.',
1, 'OOP, object-oriented programming, encapsulation, inheritance, polymorphism, abstraction, classes, objects, Java, programming paradigms', 'admin', '2025-10-25 10:00:00'),

('Data Structures and Algorithms Fundamentals', 
'<h2>Understanding Data Structures</h2>
<p>Data structures are ways of organizing and storing data in a computer so that it can be accessed and modified efficiently. They are fundamental to computer science and essential for writing efficient programs.</p>

<h3>Common Data Structures</h3>

<h4>Linear Data Structures</h4>
<ul>
<li><strong>Arrays:</strong> Fixed-size sequential collection of elements</li>
<li><strong>Linked Lists:</strong> Dynamic collection where elements point to the next element</li>
<li><strong>Stacks:</strong> Last In, First Out (LIFO) structure</li>
<li><strong>Queues:</strong> First In, First Out (FIFO) structure</li>
</ul>

<h4>Non-Linear Data Structures</h4>
<ul>
<li><strong>Trees:</strong> Hierarchical structure with nodes and edges</li>
<li><strong>Graphs:</strong> Collection of vertices connected by edges</li>
<li><strong>Hash Tables:</strong> Key-value pairs for fast data retrieval</li>
</ul>

<h3>Algorithm Complexity</h3>
<p>Understanding algorithm complexity is crucial for writing efficient code:</p>

<h4>Time Complexity (Big O Notation)</h4>
<ul>
<li><strong>O(1):</strong> Constant time - execution time doesn''t change with input size</li>
<li><strong>O(log n):</strong> Logarithmic time - execution time grows logarithmically</li>
<li><strong>O(n):</strong> Linear time - execution time grows linearly with input</li>
<li><strong>O(n²):</strong> Quadratic time - execution time grows quadratically</li>
</ul>

<h3>Common Algorithms</h3>

<h4>Sorting Algorithms</h4>
<ul>
<li>Bubble Sort - O(n²)</li>
<li>Quick Sort - O(n log n) average case</li>
<li>Merge Sort - O(n log n)</li>
<li>Heap Sort - O(n log n)</li>
</ul>

<h4>Search Algorithms</h4>
<ul>
<li>Linear Search - O(n)</li>
<li>Binary Search - O(log n)</li>
<li>Depth-First Search (DFS)</li>
<li>Breadth-First Search (BFS)</li>
</ul>

<p>Understanding these fundamental concepts is essential for any computer science student and professional developer.</p>',
'An overview of fundamental data structures (arrays, linked lists, trees, graphs) and algorithms, including complexity analysis and common sorting and searching techniques.',
1, 'data structures, algorithms, arrays, linked lists, trees, graphs, sorting, searching, complexity analysis, Big O notation, computer science', 'author1', '2025-10-26 14:30:00'),

-- Information Technology Articles
('Network Security Best Practices', 
'<h2>Introduction to Network Security</h2>
<p>Network security is critical for protecting organizational data and maintaining business continuity. This guide covers essential best practices for securing network infrastructure.</p>

<h3>Fundamental Security Principles</h3>

<h4>The CIA Triad</h4>
<ul>
<li><strong>Confidentiality:</strong> Ensuring data is accessible only to authorized users</li>
<li><strong>Integrity:</strong> Maintaining data accuracy and preventing unauthorized modifications</li>
<li><strong>Availability:</strong> Ensuring systems and data are accessible when needed</li>
</ul>

<h3>Network Security Components</h3>

<h4>Firewalls</h4>
<p>Firewalls are the first line of defense in network security:</p>
<ul>
<li><strong>Packet Filtering:</strong> Examines packets and blocks based on predefined rules</li>
<li><strong>Stateful Inspection:</strong> Tracks connection states and makes decisions based on context</li>
<li><strong>Application-Level Gateways:</strong> Proxy firewalls that operate at the application layer</li>
</ul>

<h4>Intrusion Detection Systems (IDS)</h4>
<p>IDS monitor network traffic for suspicious activities:</p>
<ul>
<li>Network-based IDS (NIDS)</li>
<li>Host-based IDS (HIDS)</li>
<li>Signature-based detection</li>
<li>Anomaly-based detection</li>
</ul>

<h3>Security Best Practices</h3>

<h4>Access Control</h4>
<ul>
<li>Implement principle of least privilege</li>
<li>Use strong authentication mechanisms</li>
<li>Enable multi-factor authentication (MFA)</li>
<li>Regular access reviews and updates</li>
</ul>

<h4>Encryption</h4>
<ul>
<li>Encrypt data in transit (TLS/SSL)</li>
<li>Encrypt data at rest</li>
<li>Use strong encryption algorithms (AES-256)</li>
<li>Proper key management practices</li>
</ul>

<h4>Regular Security Assessments</h4>
<ul>
<li>Vulnerability scanning</li>
<li>Penetration testing</li>
<li>Security audits</li>
<li>Risk assessments</li>
</ul>

<h3>Incident Response</h3>
<p>Having a well-defined incident response plan is crucial:</p>
<ol>
<li><strong>Preparation:</strong> Develop policies and procedures</li>
<li><strong>Identification:</strong> Detect and analyze incidents</li>
<li><strong>Containment:</strong> Limit the scope and impact</li>
<li><strong>Eradication:</strong> Remove the threat</li>
<li><strong>Recovery:</strong> Restore normal operations</li>
<li><strong>Lessons Learned:</strong> Improve future response</li>
</ol>

<p>Implementing these practices helps create a robust security posture for any organization.</p>',
'Comprehensive guide to network security best practices, covering firewalls, intrusion detection, access control, encryption, and incident response procedures.',
2, 'network security, firewalls, intrusion detection, encryption, access control, cybersecurity, incident response, IT security, penetration testing', 'editor1', '2025-10-27 09:15:00'),

('Cloud Computing Infrastructure Management', 
'<h2>Introduction to Cloud Computing</h2>
<p>Cloud computing has revolutionized how organizations deploy and manage IT infrastructure. This article covers key concepts and best practices for cloud infrastructure management.</p>

<h3>Cloud Service Models</h3>

<h4>Infrastructure as a Service (IaaS)</h4>
<p>Provides virtualized computing resources over the internet:</p>
<ul>
<li>Virtual machines and servers</li>
<li>Storage and networking</li>
<li>Operating systems</li>
<li>Examples: AWS EC2, Azure Virtual Machines, Google Compute Engine</li>
</ul>

<h4>Platform as a Service (PaaS)</h4>
<p>Provides development and deployment environment:</p>
<ul>
<li>Runtime environments</li>
<li>Development tools</li>
<li>Database management</li>
<li>Examples: AWS Elastic Beanstalk, Azure App Service, Google App Engine</li>
</ul>

<h4>Software as a Service (SaaS)</h4>
<p>Delivers software applications over the internet:</p>
<ul>
<li>Web-based applications</li>
<li>No installation required</li>
<li>Subscription-based pricing</li>
<li>Examples: Microsoft 365, Salesforce, Google Workspace</li>
</ul>

<h3>Cloud Deployment Models</h3>

<h4>Public Cloud</h4>
<ul>
<li>Services offered over the public internet</li>
<li>Shared infrastructure</li>
<li>Cost-effective for most workloads</li>
<li>High scalability</li>
</ul>

<h4>Private Cloud</h4>
<ul>
<li>Dedicated infrastructure for single organization</li>
<li>Enhanced security and control</li>
<li>Higher costs</li>
<li>Compliance requirements</li>
</ul>

<h4>Hybrid Cloud</h4>
<ul>
<li>Combination of public and private clouds</li>
<li>Flexibility and optimization</li>
<li>Data and application portability</li>
<li>Complex management</li>
</ul>

<h3>Infrastructure Management Best Practices</h3>

<h4>Cost Optimization</h4>
<ul>
<li>Right-sizing resources</li>
<li>Using reserved instances</li>
<li>Implementing auto-scaling</li>
<li>Regular cost monitoring and analysis</li>
</ul>

<h4>Security Management</h4>
<ul>
<li>Identity and Access Management (IAM)</li>
<li>Network security groups</li>
<li>Encryption and key management</li>
<li>Regular security assessments</li>
</ul>

<h4>Monitoring and Automation</h4>
<ul>
<li>Infrastructure as Code (IaC)</li>
<li>Continuous monitoring</li>
<li>Automated backup and recovery</li>
<li>Performance optimization</li>
</ul>

<blockquote>
"The cloud is not just about technology, it''s about enabling business transformation and innovation."
</blockquote>

<p>Successful cloud infrastructure management requires understanding these concepts and implementing appropriate strategies for your organization''s needs.</p>',
'Complete guide to cloud computing infrastructure management, covering service models (IaaS, PaaS, SaaS), deployment models, and best practices for cost optimization and security.',
2, 'cloud computing, infrastructure management, IaaS, PaaS, SaaS, AWS, Azure, Google Cloud, DevOps, automation, cost optimization', 'admin', '2025-10-28 16:45:00'),

-- Web Development Articles
('Modern JavaScript Frameworks Comparison', 
'<h2>The Evolution of JavaScript Frameworks</h2>
<p>JavaScript frameworks have transformed web development, making it easier to build complex, interactive applications. This comprehensive comparison examines the most popular modern frameworks.</p>

<h3>React</h3>
<p>Developed by Facebook, React is a library for building user interfaces with a component-based architecture.</p>

<h4>Key Features</h4>
<ul>
<li><strong>Virtual DOM:</strong> Efficient rendering through virtual representation</li>
<li><strong>Component-Based:</strong> Reusable, encapsulated components</li>
<li><strong>One-Way Data Binding:</strong> Predictable data flow</li>
<li><strong>Rich Ecosystem:</strong> Extensive third-party libraries</li>
</ul>

<h4>Pros</h4>
<ul>
<li>Large community and ecosystem</li>
<li>Excellent performance</li>
<li>Strong corporate backing</li>
<li>Great developer tools</li>
</ul>

<h4>Cons</h4>
<ul>
<li>Steep learning curve</li>
<li>Rapid pace of change</li>
<li>Just a library, not a full framework</li>
</ul>

<h3>Angular</h3>
<p>Google''s Angular is a full-featured framework for building large-scale applications.</p>

<h4>Key Features</h4>
<ul>
<li><strong>TypeScript:</strong> Built with and for TypeScript</li>
<li><strong>Dependency Injection:</strong> Built-in DI container</li>
<li><strong>Two-Way Data Binding:</strong> Automatic synchronization</li>
<li><strong>CLI Tools:</strong> Powerful command-line interface</li>
</ul>

<h4>Pros</h4>
<ul>
<li>Complete framework solution</li>
<li>Enterprise-ready</li>
<li>Strong typing with TypeScript</li>
<li>Comprehensive testing utilities</li>
</ul>

<h4>Cons</h4>
<li>Complex and heavyweight</li>
<li>Steep learning curve</li>
<li>Verbose syntax</li>
</ul>

<h3>Vue.js</h3>
<p>Vue is a progressive framework that can be adopted incrementally.</p>

<h4>Key Features</h4>
<ul>
<li><strong>Progressive Adoption:</strong> Can be used partially</li>
<li><strong>Template Syntax:</strong> HTML-based templates</li>
<li><strong>Reactive Data Binding:</strong> Automatic UI updates</li>
<li><strong>Single File Components:</strong> Encapsulated component structure</li>
</ul>

<h4>Pros</h4>
<ul>
<li>Gentle learning curve</li>
<li>Excellent documentation</li>
<li>Flexible and lightweight</li>
<li>Good performance</li>
</ul>

<h4>Cons</h4>
<ul>
<li>Smaller ecosystem compared to React/Angular</li>
<li>Less corporate backing</li>
<li>Fewer job opportunities</li>
</ul>

<h3>Svelte</h3>
<p>Svelte is a compile-time framework that generates vanilla JavaScript.</p>

<h4>Key Features</h4>
<ul>
<li><strong>Compile-Time Optimization:</strong> No runtime framework</li>
<li><strong>Smaller Bundle Sizes:</strong> Minimal JavaScript output</li>
<li><strong>Simple Syntax:</strong> Easy to learn and use</li>
<li><strong>Built-in State Management:</strong> No external libraries needed</li>
</ul>

<h3>Framework Selection Criteria</h3>

<h4>Project Requirements</h4>
<ul>
<li>Application size and complexity</li>
<li>Performance requirements</li>
<li>Team expertise</li>
<li>Timeline constraints</li>
</ul>

<h4>Technical Considerations</h4>
<ul>
<li>Learning curve</li>
<li>Community support</li>
<li>Long-term maintenance</li>
<li>Integration capabilities</li>
</ul>

<p>Choose the framework that best aligns with your project needs, team skills, and long-term goals.</p>',
'In-depth comparison of modern JavaScript frameworks including React, Angular, Vue.js, and Svelte, covering features, pros/cons, and selection criteria.',
3, 'JavaScript frameworks, React, Angular, Vue.js, Svelte, web development, frontend, component-based architecture, virtual DOM, TypeScript', 'author1', '2025-10-29 11:20:00'),

('Responsive Web Design Principles', 
'<h2>Understanding Responsive Web Design</h2>
<p>Responsive web design ensures that websites work well on all devices and screen sizes. This approach has become essential in our multi-device world.</p>

<h3>Core Principles</h3>

<h4>Fluid Grids</h4>
<p>Use relative units instead of fixed pixels:</p>
<ul>
<li>Percentages for widths</li>
<li>Em and rem units for typography</li>
<li>Flexible grid systems</li>
<li>CSS Grid and Flexbox layouts</li>
</ul>

<h4>Flexible Images</h4>
<p>Ensure images scale appropriately:</p>
<pre><code>img {
  max-width: 100%;
  height: auto;
}</code></pre>

<h4>Media Queries</h4>
<p>Apply different styles based on device characteristics:</p>
<pre><code>/* Mobile First Approach */
.container {
  width: 100%;
  padding: 1rem;
}

/* Tablet */
@media (min-width: 768px) {
  .container {
    max-width: 750px;
    margin: 0 auto;
  }
}

/* Desktop */
@media (min-width: 1024px) {
  .container {
    max-width: 1200px;
  }
}</code></pre>

<h3>Breakpoint Strategy</h3>

<h4>Common Breakpoints</h4>
<ul>
<li><strong>Mobile:</strong> 320px - 767px</li>
<li><strong>Tablet:</strong> 768px - 1023px</li>
<li><strong>Desktop:</strong> 1024px and above</li>
<li><strong>Large Desktop:</strong> 1200px and above</li>
</ul>

<h4>Mobile-First Approach</h4>
<p>Start with mobile design and enhance for larger screens:</p>
<ul>
<li>Better performance on mobile devices</li>
<li>Progressive enhancement</li>
<li>Focuses on essential content</li>
<li>Easier maintenance</li>
</ul>

<h3>CSS Techniques</h3>

<h4>Flexbox Layout</h4>
<pre><code>.flex-container {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
}

.flex-item {
  flex: 1 1 300px;
  margin: 1rem;
}</code></pre>

<h4>CSS Grid Layout</h4>
<pre><code>.grid-container {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
}</code></pre>

<h3>Typography and Spacing</h3>

<h4>Responsive Typography</h4>
<ul>
<li>Use relative units (em, rem, %)</li>
<li>Implement fluid typography</li>
<li>Ensure readable line lengths</li>
<li>Maintain proper contrast ratios</li>
</ul>

<h4>Spacing Systems</h4>
<ul>
<li>Consistent spacing scale</li>
<li>Responsive padding and margins</li>
<li>Proportional relationships</li>
<li>Touch-friendly interactive elements</li>
</ul>

<h3>Performance Considerations</h3>

<h4>Image Optimization</h4>
<ul>
<li>Use modern image formats (WebP, AVIF)</li>
<li>Implement lazy loading</li>
<li>Serve appropriate image sizes</li>
<li>Use responsive image techniques</li>
</ul>

<h4>CSS Optimization</h4>
<ul>
<li>Minimize CSS file sizes</li>
<li>Use efficient selectors</li>
<li>Avoid unnecessary animations</li>
<li>Implement critical CSS</li>
</ul>

<h3>Testing Strategies</h3>

<h4>Device Testing</h4>
<ul>
<li>Test on real devices</li>
<li>Use browser developer tools</li>
<li>Cross-browser compatibility</li>
<li>Performance testing</li>
</ul>

<blockquote>
"Responsive design is not about designing for specific devices, but about creating flexible layouts that work everywhere."
</blockquote>

<p>Implementing these responsive design principles ensures your websites provide an optimal user experience across all devices and screen sizes.</p>',
'Comprehensive guide to responsive web design principles including fluid grids, flexible images, media queries, CSS techniques, and performance optimization strategies.',
3, 'responsive web design, CSS, media queries, mobile-first, flexbox, CSS grid, breakpoints, fluid layouts, web development, UX design', 'editor1', '2025-10-29 13:10:00');

-- Create indexes for better performance
CREATE INDEX idx_articles_category ON articles(category_id);
CREATE INDEX idx_articles_created_date ON articles(created_date);
CREATE INDEX idx_articles_keywords ON articles(keywords);
CREATE INDEX idx_articles_title ON articles(title);

-- Display success message
SELECT 'Database setup completed successfully!' as status;
SELECT 'Created tables: users, categories, articles' as tables_created;
SELECT COUNT(*) as total_categories FROM categories;
SELECT COUNT(*) as total_articles FROM articles;
SELECT COUNT(*) as total_users FROM users;