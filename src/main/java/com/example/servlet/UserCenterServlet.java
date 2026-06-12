package com.example.servlet;

import com.example.model.User;
import com.example.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/user")
public class UserCenterServlet extends HttpServlet {

    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loginUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        if ("logout".equals(action)) {
            req.getSession().invalidate();
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User freshUser = userService.findById(user.getId());
        if (freshUser != null) {
            req.getSession().setAttribute("loginUser", freshUser);
            req.setAttribute("user", freshUser);
        } else {
            req.setAttribute("user", user);
        }
        req.getRequestDispatcher("/user-center.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user = (User) req.getSession().getAttribute("loginUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String phone = req.getParameter("phone");
        String address = req.getParameter("address");

        String error = userService.updateUserProfile(user.getId(), phone, address);
        if (error != null) {
            req.setAttribute("error", error);
        } else {
            req.getSession().setAttribute("loginUser", userService.findById(user.getId()));
            req.setAttribute("success", "修改成功");
        }

        User freshUser = userService.findById(user.getId());
        req.setAttribute("user", freshUser != null ? freshUser : user);
        req.getRequestDispatcher("/user-center.jsp").forward(req, resp);
    }
}
