package com.example.servlet;

import com.example.dao.UserDAO;
import com.example.model.User;
import com.example.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/user")
public class AdminUserServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final UserService userService = new UserService();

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
            case "delete":
                Integer deleteId = Integer.parseInt(req.getParameter("id"));
                if (!deleteId.equals(user.getId())) {
                    userDAO.delete(deleteId);
                }
                resp.sendRedirect(req.getContextPath() + "/admin/user");
                break;
            default:
                String keyword = req.getParameter("keyword");
                List<User> userList;
                if (keyword != null && !keyword.trim().isEmpty()) {
                    userList = userDAO.findByUsernameLike(keyword.trim());
                    req.setAttribute("keyword", keyword);
                } else {
                    userList = userDAO.findAll();
                }
                req.setAttribute("userList", userList);
                req.getRequestDispatcher("/admin/users.jsp").forward(req, resp);
                break;
        }
    }
}
