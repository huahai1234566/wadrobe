package com.example.servlet;

import com.example.dao.CartDAO;
import com.example.dao.OrderDAO;
import com.example.dao.OrderItemDAO;
import com.example.model.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.UUID;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();
    private final OrderItemDAO orderItemDAO = new OrderItemDAO();
    private final CartDAO cartDAO = new CartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loginUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "detail":
                Integer orderId = Integer.parseInt(req.getParameter("id"));
                Order order = orderDAO.findById(orderId);
                if (order != null && order.getUserId().equals(user.getId())) {
                    req.setAttribute("order", order);
                    req.getRequestDispatcher("/order-detail.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath() + "/order");
                }
                break;
            case "pay":
                Integer payId = Integer.parseInt(req.getParameter("id"));
                Order payOrder = orderDAO.findById(payId);
                if (payOrder != null && payOrder.getUserId().equals(user.getId()) && payOrder.getStatus() == Order.STATUS_UNPAID) {
                    orderDAO.updateStatus(payId, Order.STATUS_PAID);
                }
                resp.sendRedirect(req.getContextPath() + "/order?action=detail&id=" + payId);
                break;
            case "receive":
                Integer receiveId = Integer.parseInt(req.getParameter("id"));
                Order receiveOrder = orderDAO.findById(receiveId);
                if (receiveOrder != null && receiveOrder.getUserId().equals(user.getId()) && receiveOrder.getStatus() == Order.STATUS_SHIPPED) {
                    orderDAO.updateStatus(receiveId, Order.STATUS_COMPLETED);
                }
                resp.sendRedirect(req.getContextPath() + "/order?action=detail&id=" + receiveId);
                break;
            case "cancel":
                Integer cancelId = Integer.parseInt(req.getParameter("id"));
                Order cancelOrder = orderDAO.findById(cancelId);
                if (cancelOrder != null && cancelOrder.getUserId().equals(user.getId()) && cancelOrder.getStatus() == Order.STATUS_UNPAID) {
                    orderDAO.updateStatus(cancelId, Order.STATUS_CANCELLED);
                }
                resp.sendRedirect(req.getContextPath() + "/order");
                break;
            case "checkout":
                List<Cart> cartItems = cartDAO.findByUserId(user.getId());
                if (cartItems.isEmpty()) {
                    resp.sendRedirect(req.getContextPath() + "/cart");
                    return;
                }
                req.setAttribute("cartItems", cartItems);
                req.setAttribute("user", user);
                req.getRequestDispatcher("/checkout.jsp").forward(req, resp);
                break;
            default:
                List<Order> orderList = orderDAO.findByUserId(user.getId());
                req.setAttribute("orderList", orderList);
                req.getRequestDispatcher("/order-list.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user = (User) req.getSession().getAttribute("loginUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        if ("submit".equals(action)) {
            String address = req.getParameter("address");
            String phone = req.getParameter("phone");

            if (address == null || address.trim().isEmpty() || phone == null || phone.trim().isEmpty()) {
                req.setAttribute("error", "收货地址和手机号不能为空");
                resp.sendRedirect(req.getContextPath() + "/order?action=checkout");
                return;
            }

            List<Cart> cartItems = cartDAO.findByUserId(user.getId());
            if (cartItems.isEmpty()) {
                resp.sendRedirect(req.getContextPath() + "/cart");
                return;
            }

            double totalPrice = 0;
            for (Cart cart : cartItems) {
                if (cart.getClothing() != null) {
                    totalPrice += cart.getClothing().getPrice() * cart.getQuantity();
                }
            }

            Order order = new Order();
            order.setOrderNo(UUID.randomUUID().toString().replace("-", "").substring(0, 16));
            order.setUserId(user.getId());
            order.setTotalPrice(totalPrice);
            order.setStatus(Order.STATUS_UNPAID);
            order.setAddress(address.trim());
            order.setPhone(phone.trim());

            Integer orderId = orderDAO.insert(order);
            if (orderId != null) {
                order.setId(orderId);
                for (Cart cart : cartItems) {
                    if (cart.getClothing() != null) {
                        OrderItem item = new OrderItem();
                        item.setOrderId(orderId);
                        item.setClothesId(cart.getClothesId());
                        item.setClothName(cart.getClothing().getClothName());
                        item.setImage(cart.getClothing().getImage());
                        item.setPrice(cart.getClothing().getPrice());
                        item.setQuantity(cart.getQuantity());
                        orderItemDAO.insert(item);
                    }
                }
                cartDAO.deleteByUserId(user.getId());
                resp.sendRedirect(req.getContextPath() + "/order?action=detail&id=" + orderId);
            } else {
                resp.sendRedirect(req.getContextPath() + "/cart");
            }
        }
    }
}
