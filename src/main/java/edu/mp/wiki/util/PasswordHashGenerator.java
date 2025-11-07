package edu.mp.wiki.util;

import org.mindrot.jbcrypt.BCrypt;

/**
 * Simple utility to generate BCrypt password hashes for admin accounts
 * Run this class to generate hashes for custom passwords
 */
public class PasswordHashGenerator {
    
    public static void main(String[] args) {
        // Default passwords to generate hashes for
        String[] passwords = {
            "admin123",      // Simple admin password
            "password123",   // Default password
            "skwiki2025",    // SK Wiki specific password
            "admin",         // Very simple admin password
            "123456"         // Simple test password
        };
        
        System.out.println("=== BCrypt Password Hash Generator ===");
        System.out.println("Generated hashes for common admin passwords:\n");
        
        for (String password : passwords) {
            String hash = BCrypt.hashpw(password, BCrypt.gensalt());
            System.out.println("Password: '" + password + "'");
            System.out.println("Hash: '" + hash + "'");
            System.out.println("SQL: INSERT INTO users (username, password) VALUES ('admin', '" + hash + "');");
            System.out.println("---");
        }
        
        System.out.println("\n=== How to Use ===");
        System.out.println("1. Copy the hash for your desired password");
        System.out.println("2. Use it in SQL INSERT statement or database-setup.sql");
        System.out.println("3. Example:");
        System.out.println("   INSERT INTO users (username, password) VALUES ('myadmin', 'COPIED_HASH_HERE');");
        
        // Test validation
        String testPassword = "admin123";
        String testHash = BCrypt.hashpw(testPassword, BCrypt.gensalt());
        boolean isValid = BCrypt.checkpw(testPassword, testHash);
        
        System.out.println("\n=== Validation Test ===");
        System.out.println("Test password: " + testPassword);
        System.out.println("Generated hash: " + testHash);
        System.out.println("Validation result: " + (isValid ? "✅ SUCCESS" : "❌ FAILED"));
    }
    
    /**
     * Generate hash for a specific password
     */
    public static String generateHash(String password) {
        return BCrypt.hashpw(password, BCrypt.gensalt());
    }
    
    /**
     * Validate a password against a hash
     */
    public static boolean validatePassword(String password, String hash) {
        return BCrypt.checkpw(password, hash);
    }
}