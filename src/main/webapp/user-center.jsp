<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人中心 - 网上衣橱</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.1); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .nav-links { display: flex; align-items: center; gap: 20px; }
        .navbar .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; font-size: 14px; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .btn-logout { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .container { max-width: 600px; margin: 0 auto; padding: 24px; }
        .profile-card { background: #fff; border-radius: 16px; padding: 36px 32px; box-shadow: 0 4px 16px rgba(0,0,0,0.06); }
        .profile-header { text-align: center; margin-bottom: 32px; }
        .profile-header .avatar { width: 80px; height: 80px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; font-size: 36px; color: #fff; }
        .profile-header h2 { font-size: 22px; color: #333; margin-bottom: 4px; }
        .profile-header .role-tag { display: inline-block; padding: 2px 10px; background: #f0f0ff; color: #667eea; border-radius: 10px; font-size: 12px; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; font-size: 14px; color: #555; margin-bottom: 8px; font-weight: 500; }
        .form-group input { width: 100%; padding: 12px 16px; border: 2px solid #e8e8e8; border-radius: 10px; font-size: 15px; outline: none; transition: border-color 0.3s; }
        .form-group input:focus { border-color: #667eea; }
        .form-group input:disabled { background: #f8f8f8; color: #999; }
        .error-msg { background: #fff2f0; border: 1px solid #ffccc7; color: #ff4d4f; padding: 10px 14px; border-radius: 8px; font-size: 14px; margin-bottom: 20px; text-align: center; }
        .success-msg { background: #f6ffed; border: 1px solid #b7eb8f; color: #52c41a; padding: 10px 14px; border-radius: 8px; font-size: 14px; margin-bottom: 20px; text-align: center; }
        .form-actions { display: flex; gap: 12px; margin-top: 28px; }
        .btn-submit { flex: 1; padding: 12px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: #fff; border: none; border-radius: 8px; font-size: 15px; font-weight: 600; cursor: pointer; transition: opacity 0.3s; }
        .btn-submit:hover { opacity: 0.9; }
        .quick-links { display: grid; grid-template-columns: repeat(3, 1fr); gap: 12px; margin-top: 24px; }
        .quick-links a { display: block; padding: 16px; background: #f8f8f8; border-radius: 10px; text-align: center; text-decoration: none; color: #333; font-size: 14px; transition: background 0.3s; }
        .quick-links a:hover { background: #f0f0ff; }
        .quick-links a .ql-icon { font-size: 24px; margin-bottom: 6px; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    User user = (User) request.getAttribute("user");
    if (user == null) user = loginUser;
%>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/">👗 网上衣橱</a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/clothing">我的衣橱</a>
        <a href="${pageContext.request.contextPath}/cart">🛒 购物车</a>
        <a href="${pageContext.request.contextPath}/order">我的订单</a>
    </div>
    <div class="user-info">
        <span><%= user.getUsername() %></span>
        <a class="btn-logout" href="${pageContext.request.contextPath}/user?action=logout">退出</a>
    </div>
</div>

<div class="container">
    <div class="profile-card">
        <div class="profile-header">
            <div class="avatar"><%= user.getUsername() != null ? user.getUsername().substring(0, 1).toUpperCase() : "U" %></div>
            <h2><%= user.getUsername() %></h2>
            <span class="role-tag"><%= user.isAdmin() ? "管理员" : "普通用户" %></span>
        </div>

        <% if (request.getAttribute("error") != null) { %>
        <div class="error-msg">${error}</div>
        <% } %>
        <% if (request.getAttribute("success") != null) { %>
        <div class="success-msg">${success}</div>
        <% } %>

        <form method="post" action="${pageContext.request.contextPath}/user">
            <div class="form-group">
                <label>用户名</label>
                <input type="text" value="<%= user.getUsername() %>" disabled>
            </div>
            <div class="form-group">
                <label for="phone">手机号</label>
                <input type="text" id="phone" name="phone" placeholder="请输入手机号" pattern="^1[3-9]\d{9}$"
                       title="请输入正确的11位手机号"
                       value="<%= user.getPhone() != null ? user.getPhone() : "" %>">
            </div>
            <div class="form-group">
                <label for="address">收货地址</label>
                <input type="text" id="address" name="address" placeholder="请输入收货地址"
                       value="<%= user.getAddress() != null ? user.getAddress() : "" %>">
            </div>
            <div class="form-actions">
                <button type="submit" class="btn-submit" onclick="return validatePhone()">保存修改</button>
            </div>
        </form>

        <div class="quick-links">
            <a href="${pageContext.request.contextPath}/clothing">
                <div class="ql-icon">👔</div>
                我的衣橱
            </a>
            <a href="${pageContext.request.contextPath}/order">
                <div class="ql-icon">📦</div>
                我的订单
            </a>
            <a href="${pageContext.request.contextPath}/cart">
                <div class="ql-icon">🛒</div>
                购物车
            </a>
        </div>
    </div>
</div>
<script>
function validatePhone() {
    var phone = document.getElementById('phone').value.trim();
    if (phone && !/^1[3-9]\d{9}$/.test(phone)) {
        alert('请输入正确的11位手机号');
        return false;
    }
    return true;
}
</script>
</body>
</html>
