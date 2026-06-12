package com.example.servlet;

import com.example.dao.CartDAO;
import com.example.model.Cart;
import com.example.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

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
            case "add":
                Integer clothesId = Integer.parseInt(req.getParameter("clothesId"));
                Cart existing = cartDAO.findByUserAndClothes(user.getId(), clothesId);
                if (existing != null) {
                    cartDAO.updateQuantity(existing.getId(), existing.getQuantity() + 1);
                } else {
                    Cart cart = new Cart();
                    cart.setUserId(user.getId());
                    cart.setClothesId(clothesId);
                    cart.setQuantity(1);
                    cartDAO.insert(cart);
                }
                resp.sendRedirect(req.getContextPath() + "/cart");
                break;
            case "delete":
                Integer cartId = Integer.parseInt(req.getParameter("id"));
                cartDAO.delete(cartId);
                resp.sendRedirect(req.getContextPath() + "/cart");
                break;
            default:
                List<Cart> cartList = cartDAO.findByUserId(user.getId());
                req.setAttribute("cartList", cartList);
                req.getRequestDispatcher("/cart.jsp").forward(req, resp);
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
        if ("update".equals(action)) {
            Integer cartId = Integer.parseInt(req.getParameter("cartId"));
            Integer quantity = Integer.parseInt(req.getParameter("quantity"));
            if (quantity <= 0) {
                cartDAO.delete(cartId);
            } else {
                cartDAO.updateQuantity(cartId, quantity);
            }
        }
        resp.sendRedirect(req.getContextPath() + "/cart");
    }
}
