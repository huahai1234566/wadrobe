package com.example.service;

import com.example.dao.UserDAO;
import com.example.model.User;

public class UserService {

    private static final String PHONE_REGEX = "^1[3-9]\\d{9}$";

    private final UserDAO userDAO = new UserDAO();

    /**
     * 用户注册
     * @return null 表示成功，否则返回错误信息
     */
    public String register(String username, String studentId, String password, String confirmPassword, String phone, String address) {
        if (username == null || username.trim().isEmpty()) {
            return "用户名不能为空";
        }
        if (studentId == null || studentId.trim().isEmpty()) {
            return "学号不能为空";
        }
        if (password == null || password.trim().isEmpty()) {
            return "密码不能为空";
        }
        if (phone == null || phone.trim().isEmpty()) {
            return "手机号不能为空";
        }
        if (!phone.trim().matches(PHONE_REGEX)) {
            return "手机号格式不正确";
        }
        if (!password.equals(confirmPassword)) {
            return "两次密码输入不一致";
        }
        if (userDAO.existsByUsername(username.trim())) {
            return "用户名已存在";
        }
        if (userDAO.existsByStudentId(studentId.trim())) {
            return "该学号已被注册";
        }
        if (userDAO.existsByPhone(phone.trim())) {
            return "该手机号已被注册";
        }

        User user = new User();
        user.setUsername(username.trim());
        user.setStudentId(studentId.trim());
        user.setPassword(password);
        user.setPhone(phone.trim());
        user.setAddress(address != null ? address.trim() : null);
        user.setRole(User.ROLE_USER);

        boolean success = userDAO.insert(user);
        return success ? null : "注册失败，请重试";
    }

    /**
     * 用户登录
     * @param loginType "user" 普通用户端，"admin" 管理端
     * @return 登录成功返回 User，失败返回 null
     */
    public User login(String loginId, String password, String loginType) {
        if (loginId == null || loginId.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            return null;
        }

        // 按手机号查找，找不到再按学号查找
        User user = userDAO.findByPhone(loginId.trim());
        if (user == null) {
            user = userDAO.findByStudentId(loginId.trim());
        }
        if (user == null || !user.getPassword().equals(password)) {
            return null;
        }

        if ("admin".equals(loginType)) {
            if (!user.isAdmin()) return null;
        } else {
            if (!user.isNormalUser()) return null;
        }

        return user;
    }

    /**
     * 更新用户信息（含手机号去重校验）
     * @return null 表示成功，否则返回错误信息
     */
    public String updateUserProfile(Integer userId, String phone, String address) {
        if (phone != null && !phone.trim().isEmpty()) {
            if (!phone.trim().matches(PHONE_REGEX)) {
                return "手机号格式不正确";
            }
            User existing = userDAO.findByPhone(phone.trim());
            if (existing != null && !existing.getId().equals(userId)) {
                return "该手机号已被其他用户使用";
            }
        }

        User user = userDAO.findById(userId);
        if (user == null) return "用户不存在";

        user.setPhone(phone != null ? phone.trim() : null);
        user.setAddress(address != null ? address.trim() : null);

        return userDAO.update(user) ? null : "修改失败";
    }

    public User findById(Integer id) {
        return userDAO.findById(id);
    }

    public User findByUsername(String username) {
        if (username == null || username.trim().isEmpty()) return null;
        return userDAO.findByUsername(username.trim());
    }

    public User findByStudentId(String studentId) {
        if (studentId == null || studentId.trim().isEmpty()) return null;
        return userDAO.findByStudentId(studentId.trim());
    }

    public User findByPhone(String phone) {
        if (phone == null || phone.trim().isEmpty()) return null;
        return userDAO.findByPhone(phone.trim());
    }

    public boolean updateUser(User user) {
        return userDAO.update(user);
    }
}
