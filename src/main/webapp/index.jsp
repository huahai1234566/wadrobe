<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.dao.CartDAO" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>网上衣橱 - 首页</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.1); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .nav-links { display: flex; align-items: center; gap: 20px; }
        .navbar .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; font-size: 14px; transition: color 0.3s; }
        .navbar .nav-links a:hover { color: #fff; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .user-info .nickname { font-size: 15px; }
        .navbar .user-info .btn-logout { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; transition: background 0.3s; }
        .navbar .user-info .btn-logout:hover { background: rgba(255,255,255,0.35); }
        .navbar .cart-badge { position: relative; }
        .navbar .cart-badge .badge { position: absolute; top: -8px; right: -10px; background: #ff4d4f; color: #fff; font-size: 11px; padding: 1px 6px; border-radius: 10px; min-width: 18px; text-align: center; }
        .welcome-section { max-width: 900px; margin: 60px auto; text-align: center; }
        .welcome-section h2 { font-size: 28px; color: #333; margin-bottom: 12px; }
        .welcome-section p { color: #888; font-size: 16px; margin-bottom: 40px; }
        .feature-cards { display: grid; grid-template-columns: repeat(4, 1fr); gap: 24px; max-width: 900px; margin: 0 auto; }
        .card { background: #fff; border-radius: 12px; padding: 32px 24px; box-shadow: 0 4px 16px rgba(0,0,0,0.06); transition: transform 0.3s; text-decoration: none; color: inherit; display: block; }
        .card:hover { transform: translateY(-4px); }
        .card .icon { font-size: 40px; margin-bottom: 16px; }
        .card h3 { font-size: 18px; color: #333; margin-bottom: 8px; }
        .card p { color: #999; font-size: 14px; }
        .no-login { text-align: center; margin-top: 100px; }
        .no-login p { color: #999; font-size: 16px; margin-bottom: 20px; }
        .no-login .btn-group { display: flex; gap: 16px; justify-content: center; }
        .no-login a { display: inline-block; padding: 12px 32px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: #fff; text-decoration: none; border-radius: 10px; font-size: 16px; font-weight: 600; }
        .no-login .btn-register { background: #fff; color: #667eea; border: 2px solid #667eea; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null) {
%>
<div class="no-login">
    <div style="font-size:64px; margin-bottom:20px;">👗</div>
    <h2 style="color:#333; margin-bottom:12px;">欢迎来到网上衣橱</h2>
    <p>请先登录以管理你的穿搭</p>
    <div class="btn-group">
        <a href="${pageContext.request.contextPath}/login">去登录</a>
        <a href="${pageContext.request.contextPath}/register" class="btn-register">注册账号</a>
    </div>
</div>
<%
    } else {
        String displayName = loginUser.getUsername() != null ? loginUser.getUsername() : "用户";
        int cartCount = new CartDAO().countByUserId(loginUser.getId());
%>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/">👗 网上衣橱</a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/clothing">我的衣橱</a>
        <a href="${pageContext.request.contextPath}/cart" class="cart-badge">🛒 购物车<% if (cartCount > 0) { %><span class="badge"><%= cartCount %></span><% } %></a>
        <a href="${pageContext.request.contextPath}/order">我的订单</a>
        <% if (loginUser.isAdmin()) { %>
        <a href="${pageContext.request.contextPath}/admin/order" style="color:#ffd700;">管理后台</a>
        <% } %>
    </div>
    <div class="user-info">
        <a href="${pageContext.request.contextPath}/user" style="color:#fff; text-decoration:none;"><span class="nickname"><%= displayName %></span></a>
        <a class="btn-logout" href="${pageContext.request.contextPath}/user?action=logout">退出</a>
    </div>
</div>
<div class="welcome-section">
    <h2>你好，<%= displayName %>！</h2>
    <p>欢迎回到你的网上衣橱，今天想穿什么呢？</p>
    <div class="feature-cards">
        <a href="${pageContext.request.contextPath}/clothing" class="card">
            <div class="icon">👔</div>
            <h3>我的衣橱</h3>
            <p>浏览和管理你的所有衣物</p>
        </a>
        <a href="${pageContext.request.contextPath}/clothing?action=add" class="card">
            <div class="icon">✨</div>
            <h3>添加衣物</h3>
            <p>上架新的服装单品</p>
        </a>
        <a href="${pageContext.request.contextPath}/cart" class="card">
            <div class="icon">🛒</div>
            <h3>购物车</h3>
            <p>查看已选中的商品</p>
        </a>
        <a href="${pageContext.request.contextPath}/order" class="card">
            <div class="icon">📦</div>
            <h3>我的订单</h3>
            <p>查看订单状态和历史</p>
        </a>
    </div>
</div>
<% } %>
</body>
</html>
