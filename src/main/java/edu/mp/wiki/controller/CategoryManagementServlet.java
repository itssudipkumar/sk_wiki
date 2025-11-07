package edu.mp.wiki.controller;

import edu.mp.wiki.dao.CategoryDAO;
import edu.mp.wiki.model.Category;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * Servlet for managing categories (CRUD operations)
 * Handles create, read, update, and delete operations for categories
 */
public class CategoryManagementServlet extends HttpServlet {
    
    private CategoryDAO categoryDAO;
    
    @Override
    public void init() throws ServletException {
        categoryDAO = new CategoryDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in and is admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("isLoggedIn") == null || 
            !(Boolean.TRUE.equals(session.getAttribute("isAdmin")))) {
            
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        if (action == null) action = "list";
        
        try {
            switch (action) {
                case "list":
                    listCategories(request, response);
                    break;
                case "new":
                    showNewForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "view":
                    viewCategory(request, response);
                    break;
                case "delete":
                    deleteCategory(request, response);
                    break;
                default:
                    listCategories(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in and is admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("isLoggedIn") == null || 
            !(Boolean.TRUE.equals(session.getAttribute("isAdmin")))) {
            
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        if (action == null) action = "";
        
        try {
            switch (action) {
                case "create":
                    createCategory(request, response);
                    break;
                case "update":
                    updateCategory(request, response);
                    break;
                default:
                    listCategories(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    /**
     * List all categories with management options
     */
    private void listCategories(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Category> categories = categoryDAO.getAllCategories();
        
        // Add article count for each category
        for (Category category : categories) {
            int articleCount = categoryDAO.getArticleCountForCategory(category.getCategoryId());
            category.setArticleCount(articleCount);
        }
        
        request.setAttribute("categories", categories);
        request.setAttribute("pageTitle", "Category Management");
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-categories.jsp");
        dispatcher.forward(request, response);
    }
    
    /**
     * Show form for creating new category
     */
    private void showNewForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setAttribute("pageTitle", "Create New Category");
        request.setAttribute("isEdit", false);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-category-form.jsp");
        dispatcher.forward(request, response);
    }
    
    /**
     * Show form for editing existing category
     */
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int categoryId = Integer.parseInt(request.getParameter("id"));
        Category category = categoryDAO.getCategoryById(categoryId);
        
        if (category == null) {
            request.setAttribute("errorMessage", "Category not found.");
            listCategories(request, response);
            return;
        }
        
        request.setAttribute("category", category);
        request.setAttribute("pageTitle", "Edit Category");
        request.setAttribute("isEdit", true);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-category-form.jsp");
        dispatcher.forward(request, response);
    }
    
    /**
     * View single category details for admin
     */
    private void viewCategory(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int categoryId = Integer.parseInt(request.getParameter("id"));
        Category category = categoryDAO.getCategoryById(categoryId);
        
        if (category == null) {
            request.setAttribute("errorMessage", "Category not found.");
            listCategories(request, response);
            return;
        }
        
        int articleCount = categoryDAO.getArticleCountForCategory(categoryId);
        category.setArticleCount(articleCount);
        
        request.setAttribute("category", category);
        request.setAttribute("pageTitle", "View Category");
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-category-view.jsp");
        dispatcher.forward(request, response);
    }
    
    /**
     * Create new category
     */
    private void createCategory(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        
        // Validation
        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Category name is required.");
            showNewForm(request, response);
            return;
        }
        
        // Check for duplicate name
        if (categoryDAO.categoryNameExists(name.trim(), null)) {
            request.setAttribute("errorMessage", "Category name already exists. Please choose a different name.");
            showNewForm(request, response);
            return;
        }
        
        Category category = new Category();
        category.setName(name.trim());
        category.setDescription(description != null ? description.trim() : "");
        
        boolean success = categoryDAO.addCategory(category);
        
        if (success) {
            request.setAttribute("successMessage", "Category created successfully!");
            response.sendRedirect(request.getContextPath() + "/admin/categories");
            return;
        } else {
            request.setAttribute("errorMessage", "Failed to create category. Please try again.");
            showNewForm(request, response);
        }
    }
    
    /**
     * Update existing category
     */
    private void updateCategory(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String categoryIdStr = request.getParameter("categoryId");
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        
        // Validation
        if (categoryIdStr == null || categoryIdStr.trim().isEmpty() ||
            name == null || name.trim().isEmpty()) {
            
            request.setAttribute("errorMessage", "Category ID and name are required.");
            showEditForm(request, response);
            return;
        }
        
        try {
            int categoryId = Integer.parseInt(categoryIdStr);
            
            // Verify category exists
            if (!categoryDAO.categoryExists(categoryId)) {
                request.setAttribute("errorMessage", "Category not found.");
                listCategories(request, response);
                return;
            }
            
            // Check for duplicate name (excluding current category)
            if (categoryDAO.categoryNameExists(name.trim(), categoryId)) {
                request.setAttribute("errorMessage", "Category name already exists. Please choose a different name.");
                showEditForm(request, response);
                return;
            }
            
            Category category = new Category();
            category.setCategoryId(categoryId);
            category.setName(name.trim());
            category.setDescription(description != null ? description.trim() : "");
            
            boolean success = categoryDAO.updateCategory(category);
            
            if (success) {
                request.setAttribute("successMessage", "Category updated successfully!");
                response.sendRedirect(request.getContextPath() + "/admin/categories");
                return;
            } else {
                request.setAttribute("errorMessage", "Failed to update category. Please try again.");
                showEditForm(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid category ID.");
            showEditForm(request, response);
        }
    }
    
    /**
     * Delete category
     */
    private void deleteCategory(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String categoryIdStr = request.getParameter("id");
        
        if (categoryIdStr == null || categoryIdStr.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Category ID is required.");
            listCategories(request, response);
            return;
        }
        
        try {
            int categoryId = Integer.parseInt(categoryIdStr);
            
            // Verify category exists
            if (!categoryDAO.categoryExists(categoryId)) {
                request.setAttribute("errorMessage", "Category not found.");
                listCategories(request, response);
                return;
            }
            
            // Check if category has articles
            int articleCount = categoryDAO.getArticleCountForCategory(categoryId);
            if (articleCount > 0) {
                request.setAttribute("errorMessage", 
                    "Cannot delete category. It contains " + articleCount + " article(s). " +
                    "Please move or delete all articles from this category first.");
                listCategories(request, response);
                return;
            }
            
            boolean success = categoryDAO.deleteCategory(categoryId);
            
            if (success) {
                request.setAttribute("successMessage", "Category deleted successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to delete category. Please try again.");
            }
            
            response.sendRedirect(request.getContextPath() + "/admin/categories");
            
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid category ID.");
            listCategories(request, response);
        }
    }
}