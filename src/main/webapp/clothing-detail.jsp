<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Clothing" %>
<%@ page import="com.example.dao.CartDAO" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>服装详情 - 网上衣橱</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.1); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .nav-links { display: flex; align-items: center; gap: 20px; }
        .navbar .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; font-size: 14px; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .btn-logout { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .navbar .cart-badge { position: relative; }
        .navbar .cart-badge .badge { position: absolute; top: -8px; right: -10px; background: #ff4d4f; color: #fff; font-size: 11px; padding: 1px 6px; border-radius: 10px; min-width: 18px; text-align: center; }
        .container { max-width: 900px; margin: 0 auto; padding: 24px; }
        .detail-card { background: #fff; border-radius: 16px; overflow: hidden; box-shadow: 0 4px 16px rgba(0,0,0,0.06); display: grid; grid-template-columns: 1fr 1fr; }
        .detail-image { background: #f0f0f0; display: flex; align-items: center; justify-content: center; min-height: 400px; }
        .detail-image img { width: 100%; height: 100%; object-fit: cover; }
        .detail-image .no-image { font-size: 80px; color: #ddd; }
        .detail-info { padding: 36px; display: flex; flex-direction: column; justify-content: center; }
        .detail-info h1 { font-size: 28px; color: #333; margin-bottom: 16px; }
        .detail-info .tags { display: flex; gap: 8px; margin-bottom: 20px; flex-wrap: wrap; }
        .detail-info .tag { background: #f0f0ff; color: #667eea; padding: 4px 14px; border-radius: 12px; font-size: 13px; }
        .detail-info .info-list { margin-bottom: 20px; }
        .detail-info .info-item { display: flex; padding: 8px 0; font-size: 14px; border-bottom: 1px solid #f5f5f5; }
        .detail-info .info-item .label { color: #999; width: 60px; }
        .detail-info .info-item .value { color: #333; }
        .detail-info .price { font-size: 32px; color: #ff4d4f; font-weight: 700; margin-bottom: 28px; }
        .detail-info .actions { display: flex; gap: 12px; }
        .detail-info .btn-cart { padding: 14px 36px; background: linear-gradient(135deg, #52c41a 0%, #389e0d 100%); color: #fff; border: none; border-radius: 10px; font-size: 16px; font-weight: 600; cursor: pointer; text-decoration: none; transition: opacity 0.3s; }
        .detail-info .btn-cart:hover { opacity: 0.9; }
        .detail-info .btn-back { padding: 14px 36px; background: #f0f0f0; color: #666; border: none; border-radius: 10px; font-size: 16px; cursor: pointer; text-decoration: none; text-align: center; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    Clothing clothing = (Clothing) request.getAttribute("clothing");
    if (clothing == null) { response.sendRedirect(request.getContextPath() + "/clothing"); return; }
    int cartCount = new CartDAO().countByUserId(loginUser.getId());
%>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/">👗 网上衣橱</a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/clothing">我的衣橱</a>
        <a href="${pageContext.request.contextPath}/cart" class="cart-badge">🛒 购物车<% if (cartCount > 0) { %><span class="badge"><%= cartCount %></span><% } %></a>
        <a href="${pageContext.request.contextPath}/order">我的订单</a>
    </div>
    <div class="user-info">
        <a href="${pageContext.request.contextPath}/user" style="color:#fff; text-decoration:none;"><span><%= loginUser.getUsername() %></span></a>
        <a class="btn-logout" href="${pageContext.request.contextPath}/user?action=logout">退出</a>
    </div>
</div>

<div class="container">
    <div class="detail-card">
        <div class="detail-image">
            <% if (clothing.getImage() != null && !clothing.getImage().isEmpty()) { %>
            <img src="${pageContext.request.contextPath}/<%= clothing.getImage() %>" alt="<%= clothing.getClothName() %>">
            <% } else { %>
            <span class="no-image">👔</span>
            <% } %>
        </div>
        <div class="detail-info">
            <h1><%= clothing.getClothName() %></h1>
            <div class="tags">
                <span class="tag"><%= clothing.getTypeId() == 1 ? "衣服" : clothing.getTypeId() == 2 ? "帽子" : "鞋" %></span>
                <% if (clothing.getStyle() != null && !clothing.getStyle().isEmpty()) { %>
                <span class="tag"><%= clothing.getStyle() %></span>
                <% } %>
            </div>
            <div class="info-list">
                <div class="info-item"><span class="label">类别</span><span class="value"><%= clothing.getTypeId() == 1 ? "衣服" : clothing.getTypeId() == 2 ? "帽子" : "鞋" %></span></div>
                <div class="info-item"><span class="label">风格</span><span class="value"><%= clothing.getStyle() != null ? clothing.getStyle() : "-" %></span></div>
                <div class="info-item"><span class="label">尺码</span><span class="value"><%= clothing.getSize() != null ? clothing.getSize() : "-" %></span></div>
                <div class="info-item"><span class="label">价格</span><span class="value" style="color:#ff4d4f; font-weight:600;">&yen;<%= String.format("%.2f", clothing.getPrice()) %></span></div>
            </div>
            <div class="actions">
                <a href="${pageContext.request.contextPath}/cart?action=add&clothesId=<%= clothing.getId() %>" class="btn-cart">加入购物车</a>
                <a href="${pageContext.request.contextPath}/clothing" class="btn-back">返回列表</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
