package com.example.servlet;

import com.example.model.User;
import com.example.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(urlPatterns = {"/login", "/register"})
public class LoginOrRegServlet extends HttpServlet {

    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String servletPath = req.getServletPath();
        if ("/register".equals(servletPath)) {
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String servletPath = req.getServletPath();

        if ("/register".equals(servletPath)) {
            handleRegister(req, resp);
        } else {
            handleLogin(req, resp);
        }
    }

    /**
     * 处理注册请求
     */
    private void handleRegister(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String studentId = req.getParameter("studentId");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");

        String error = userService.register(username, studentId, password, confirmPassword, phone, address);

        if (error != null) {
            // 注册失败，回显表单数据
            req.setAttribute("error", error);
            req.setAttribute("username", username);
            req.setAttribute("studentId", studentId);
            req.setAttribute("phone", phone);
            req.setAttribute("address", address);
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        // 注册成功，跳转登录页
        resp.sendRedirect(req.getContextPath() + "/login?registered=1");
    }

    /**
     * 处理登录请求
     */
    private void handleLogin(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String loginId = req.getParameter("loginId");
        String password = req.getParameter("password");
        String loginType = req.getParameter("loginType");
        if (loginType == null || loginType.isEmpty()) {
            loginType = "user";
        }

        User user = userService.login(loginId, password, loginType);

        if (user == null) {
            String errorMsg;
            // 按手机号和学号都查一遍，判断是账号不存在还是密码错误
            User rawUser = userService.findByPhone(loginId);
            if (rawUser == null) {
                rawUser = userService.findByStudentId(loginId);
            }
            if (rawUser == null || !rawUser.getPassword().equals(password)) {
                errorMsg = "手机号/学号或密码错误";
            } else {
                // 密码正确但角色不匹配
                if ("admin".equals(loginType)) {
                    errorMsg = "该账号不是管理员，无法登录管理后台";
                } else {
                    errorMsg = "管理员账号请从管理后台登录";
                }
            }
            req.setAttribute("error", errorMsg);
            req.setAttribute("loginId", loginId);
            req.setAttribute("loginType", loginType);
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        // 登录成功，写入 session
        HttpSession session = req.getSession();
        session.setAttribute("loginUser", user);

        // 根据角色跳转不同首页
        if (user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/admin/order");
        } else {
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
        }
    }
}
