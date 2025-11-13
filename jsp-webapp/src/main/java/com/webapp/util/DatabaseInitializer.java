package com.webapp.util;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

import java.sql.Connection;
import java.sql.Statement;

/**
 * Database Initializer - Creates tables on application startup
 */
@WebListener
public class DatabaseInitializer implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("Initializing database...");
        createTables();
        System.out.println("Database initialization complete!");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("Application shutting down...");
    }

    private void createTables() {
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement()) {

            // Create Users table
            String createUsersTable = "CREATE TABLE IF NOT EXISTS users (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "username VARCHAR(100) NOT NULL UNIQUE, " +
                    "email VARCHAR(150) NOT NULL UNIQUE, " +
                    "password VARCHAR(255) NOT NULL, " +
                    "full_name VARCHAR(200), " +
                    "phone VARCHAR(20), " +
                    "address TEXT, " +
                    "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                    "updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP" +
                    ")";
            stmt.execute(createUsersTable);
            System.out.println("Users table created successfully");

            // Create Products table
            String createProductsTable = "CREATE TABLE IF NOT EXISTS products (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "name VARCHAR(200) NOT NULL, " +
                    "description TEXT, " +
                    "price DECIMAL(10,2) NOT NULL, " +
                    "category VARCHAR(100), " +
                    "stock_quantity INT DEFAULT 0, " +
                    "image_url VARCHAR(500), " +
                    "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                    "updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP" +
                    ")";
            stmt.execute(createProductsTable);
            System.out.println("Products table created successfully");

            // Create Categories table
            String createCategoriesTable = "CREATE TABLE IF NOT EXISTS categories (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "name VARCHAR(100) NOT NULL UNIQUE, " +
                    "description TEXT, " +
                    "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP" +
                    ")";
            stmt.execute(createCategoriesTable);
            System.out.println("Categories table created successfully");

            // Create Orders table
            String createOrdersTable = "CREATE TABLE IF NOT EXISTS orders (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "user_id INT, " +
                    "total_amount DECIMAL(10,2), " +
                    "status VARCHAR(50) DEFAULT 'Pending', " +
                    "shipping_address TEXT, " +
                    "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                    "FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE" +
                    ")";
            stmt.execute(createOrdersTable);
            System.out.println("Orders table created successfully");

            // Insert sample data
            insertSampleData(stmt);

        } catch (Exception e) {
            System.err.println("Error creating tables: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void insertSampleData(Statement stmt) {
        try {
            // Insert sample users
            stmt.execute("INSERT INTO users (username, email, password, full_name, phone, address) " +
                    "SELECT * FROM (SELECT 'john_doe', 'john@example.com', 'password123', 'John Doe', '555-1234', '123 Main St') AS tmp " +
                    "WHERE NOT EXISTS (SELECT username FROM users WHERE username = 'john_doe') LIMIT 1");

            stmt.execute("INSERT INTO users (username, email, password, full_name, phone, address) " +
                    "SELECT * FROM (SELECT 'jane_smith', 'jane@example.com', 'password456', 'Jane Smith', '555-5678', '456 Oak Ave') AS tmp " +
                    "WHERE NOT EXISTS (SELECT username FROM users WHERE username = 'jane_smith') LIMIT 1");

            // Insert sample categories
            stmt.execute("INSERT INTO categories (name, description) " +
                    "SELECT * FROM (SELECT 'Electronics', 'Electronic devices and accessories') AS tmp " +
                    "WHERE NOT EXISTS (SELECT name FROM categories WHERE name = 'Electronics') LIMIT 1");

            stmt.execute("INSERT INTO categories (name, description) " +
                    "SELECT * FROM (SELECT 'Clothing', 'Fashion and apparel') AS tmp " +
                    "WHERE NOT EXISTS (SELECT name FROM categories WHERE name = 'Clothing') LIMIT 1");

            stmt.execute("INSERT INTO categories (name, description) " +
                    "SELECT * FROM (SELECT 'Books', 'Books and publications') AS tmp " +
                    "WHERE NOT EXISTS (SELECT name FROM categories WHERE name = 'Books') LIMIT 1");

            // Insert sample products
            stmt.execute("INSERT INTO products (name, description, price, category, stock_quantity, image_url) " +
                    "SELECT * FROM (SELECT 'Laptop Pro', 'High-performance laptop', 999.99, 'Electronics', 10, 'https://via.placeholder.com/300x200?text=Laptop') AS tmp " +
                    "WHERE NOT EXISTS (SELECT name FROM products WHERE name = 'Laptop Pro') LIMIT 1");

            stmt.execute("INSERT INTO products (name, description, price, category, stock_quantity, image_url) " +
                    "SELECT * FROM (SELECT 'Smartphone X', 'Latest smartphone model', 799.99, 'Electronics', 25, 'https://via.placeholder.com/300x200?text=Phone') AS tmp " +
                    "WHERE NOT EXISTS (SELECT name FROM products WHERE name = 'Smartphone X') LIMIT 1");

            stmt.execute("INSERT INTO products (name, description, price, category, stock_quantity, image_url) " +
                    "SELECT * FROM (SELECT 'Designer T-Shirt', 'Premium cotton t-shirt', 29.99, 'Clothing', 50, 'https://via.placeholder.com/300x200?text=T-Shirt') AS tmp " +
                    "WHERE NOT EXISTS (SELECT name FROM products WHERE name = 'Designer T-Shirt') LIMIT 1");

            System.out.println("Sample data inserted successfully");
        } catch (Exception e) {
            System.err.println("Error inserting sample data: " + e.getMessage());
        }
    }
}
