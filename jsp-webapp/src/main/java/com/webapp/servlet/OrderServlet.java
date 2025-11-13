package com.webapp.servlet;

import com.webapp.dao.OrderDAO;
import com.webapp.dao.UserDAO;
import com.webapp.model.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/orders/*")
public class OrderServlet extends HttpServlet {
    private OrderDAO orderDAO;
    private UserDAO userDAO;

    @Override
    public void init() {
        orderDAO = new OrderDAO();
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = getAction(request);
        switch (action) {
            case "add": showAddForm(request, response); break;
            case "edit": showEditForm(request, response); break;
            case "view": viewOrder(request, response); break;
            default: listOrders(request, response); break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = getAction(request);
        switch (action) {
            case "add": addOrder(request, response); break;
            case "update": updateOrder(request, response); break;
            case "delete": deleteOrder(request, response); break;
        }
    }

    private String getAction(HttpServletRequest request) {
        String pathInfo = request.getPathInfo();
        return (pathInfo == null || pathInfo.equals("/")) ? "list" : pathInfo.substring(1);
    }

    private void listOrders(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("orders", orderDAO.getAllOrders());
        request.getRequestDispatcher("/orders/list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("users", userDAO.getAllUsers());
        request.getRequestDispatcher("/orders/add.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Order order = orderDAO.getOrderById(id);
        if (order != null) {
            request.setAttribute("order", order);
            request.setAttribute("users", userDAO.getAllUsers());
            request.getRequestDispatcher("/orders/edit.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/orders/list");
        }
    }

    private void viewOrder(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Order order = orderDAO.getOrderById(id);
        if (order != null) {
            request.setAttribute("order", order);
            request.getRequestDispatcher("/orders/view.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/orders/list");
        }
    }

    private void addOrder(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Order order = new Order(
            Integer.parseInt(request.getParameter("userId")),
            new BigDecimal(request.getParameter("totalAmount")),
            request.getParameter("status"),
            request.getParameter("shippingAddress")
        );
        if (orderDAO.createOrder(order)) {
            request.getSession().setAttribute("successMessage", "Order created successfully!");
        }
        response.sendRedirect(request.getContextPath() + "/orders/list");
    }

    private void updateOrder(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Order order = new Order(
            Integer.parseInt(request.getParameter("userId")),
            new BigDecimal(request.getParameter("totalAmount")),
            request.getParameter("status"),
            request.getParameter("shippingAddress")
        );
        order.setId(Integer.parseInt(request.getParameter("id")));
        if (orderDAO.updateOrder(order)) {
            request.getSession().setAttribute("successMessage", "Order updated successfully!");
        }
        response.sendRedirect(request.getContextPath() + "/orders/list");
    }

    private void deleteOrder(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if (orderDAO.deleteOrder(Integer.parseInt(request.getParameter("id")))) {
            request.getSession().setAttribute("successMessage", "Order deleted successfully!");
        }
        response.sendRedirect(request.getContextPath() + "/orders/list");
    }
}
