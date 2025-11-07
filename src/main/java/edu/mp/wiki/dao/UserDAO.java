package edu.mp.wiki.dao;

import edu.mp.wiki.model.User;
import edu.mp.wiki.model.DBUtil;
import java.sql.*;
import org.mindrot.jbcrypt.BCrypt;

public class UserDAO {
    // Register new user (store bcrypt hash)
    public boolean register(User user) {
        try (Connection conn = DBUtil.getConnection()) {
            String hashed = BCrypt.hashpw(user.getPassword(),
                    BCrypt.gensalt());
            String sql = "INSERT INTO users (username, password) VALUES (?,                    ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, user.getUsername());
            stmt.setString(2, hashed);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Validate login
    public boolean validate(User user) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT password FROM users WHERE username=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, user.getUsername());
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                String storedHash = rs.getString("password");
                return BCrypt.checkpw(user.getPassword(), storedHash);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Check if user is admin
    public boolean isAdmin(String username) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT is_admin FROM users WHERE username=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getBoolean("is_admin");
            }
        } catch (Exception e) {
            // If column doesn't exist or error, fall through to hardcoded check
            e.printStackTrace();
        }
        
        // Fallback for existing databases or if user not found
        // Check for hardcoded admin usernames
        return "admin".equalsIgnoreCase(username) || "administrator".equalsIgnoreCase(username);
    }
}