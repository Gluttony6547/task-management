package com.webapp.servlet;

import com.webapp.dao.CategoryDAO;
import com.webapp.model.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/categories/*")
public class CategoryServlet extends HttpServlet {
    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = getAction(request);
        switch (action) {
            case "add": request.getRequestDispatcher("/categories/add.jsp").forward(request, response); break;
            case "edit": showEditForm(request, response); break;
            default: listCategories(request, response); break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = getAction(request);
        switch (action) {
            case "add": addCategory(request, response); break;
            case "update": updateCategory(request, response); break;
            case "delete": deleteCategory(request, response); break;
        }
    }

    private String getAction(HttpServletRequest request) {
        String pathInfo = request.getPathInfo();
        return (pathInfo == null || pathInfo.equals("/")) ? "list" : pathInfo.substring(1);
    }

    private void listCategories(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.getRequestDispatcher("/categories/list.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Category category = categoryDAO.getCategoryById(id);
        if (category != null) {
            request.setAttribute("category", category);
            request.getRequestDispatcher("/categories/edit.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/categories/list");
        }
    }

    private void addCategory(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Category category = new Category(request.getParameter("name"), request.getParameter("description"));
        if (categoryDAO.createCategory(category)) {
            request.getSession().setAttribute("successMessage", "Category created successfully!");
        }
        response.sendRedirect(request.getContextPath() + "/categories/list");
    }

    private void updateCategory(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Category category = new Category(request.getParameter("name"), request.getParameter("description"));
        category.setId(Integer.parseInt(request.getParameter("id")));
        if (categoryDAO.updateCategory(category)) {
            request.getSession().setAttribute("successMessage", "Category updated successfully!");
        }
        response.sendRedirect(request.getContextPath() + "/categories/list");
    }

    private void deleteCategory(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if (categoryDAO.deleteCategory(Integer.parseInt(request.getParameter("id")))) {
            request.getSession().setAttribute("successMessage", "Category deleted successfully!");
        }
        response.sendRedirect(request.getContextPath() + "/categories/list");
    }
}
