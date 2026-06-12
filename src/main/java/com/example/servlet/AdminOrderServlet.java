package com.example.servlet;

import com.example.dao.OrderDAO;
import com.example.model.Order;
import com.example.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/order")
public class AdminOrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loginUser");
        if (user == null || !user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "ship":
                Integer shipId = Integer.parseInt(req.getParameter("id"));
                Order shipOrder = orderDAO.findById(shipId);
                if (shipOrder != null && shipOrder.getStatus() == Order.STATUS_PAID) {
                    orderDAO.updateStatus(shipId, Order.STATUS_SHIPPED);
                }
                resp.sendRedirect(req.getContextPath() + "/admin/order");
                break;
            case "detail":
                Integer detailId = Integer.parseInt(req.getParameter("id"));
                Order order = orderDAO.findById(detailId);
                req.setAttribute("order", order);
                req.getRequestDispatcher("/admin/order-detail.jsp").forward(req, resp);
                break;
            default:
                String statusStr = req.getParameter("status");
                List<Order> orderList;
                if (statusStr != null && !statusStr.isEmpty()) {
                    orderList = orderDAO.findByStatus(Integer.parseInt(statusStr));
                    req.setAttribute("filterStatus", statusStr);
                } else {
                    orderList = orderDAO.findAll();
                }
                req.setAttribute("orderList", orderList);
                req.getRequestDispatcher("/admin/orders.jsp").forward(req, resp);
                break;
        }
    }
}
