<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Clothing" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.dao.CartDAO" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的衣橱 - 网上衣橱</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.1); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .nav-links { display: flex; align-items: center; gap: 20px; }
        .navbar .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; font-size: 14px; transition: color 0.3s; }
        .navbar .nav-links a:hover { color: #fff; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .btn-logout { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .navbar .cart-badge { position: relative; }
        .navbar .cart-badge .badge { position: absolute; top: -8px; right: -10px; background: #ff4d4f; color: #fff; font-size: 11px; padding: 1px 6px; border-radius: 10px; min-width: 18px; text-align: center; }
        .container { max-width: 1200px; margin: 0 auto; padding: 24px; }
        .page-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; }
        .page-header h2 { font-size: 24px; color: #333; }
        .btn-add { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: #fff; border: none; padding: 10px 24px; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; text-decoration: none; display: inline-block; transition: opacity 0.3s; }
        .btn-add:hover { opacity: 0.9; }
        .filter-bar { background: #fff; border-radius: 12px; padding: 16px 20px; margin-bottom: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.05); display: flex; align-items: center; gap: 12px; flex-wrap: wrap; }
        .filter-bar label { font-size: 14px; color: #666; }
        .filter-bar select, .filter-bar input[type="text"] { padding: 8px 12px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; outline: none; background: #fff; }
        .filter-bar select:focus, .filter-bar input[type="text"]:focus { border-color: #667eea; }
        .filter-bar input[type="text"] { width: 180px; }
        .filter-bar .btn-filter { background: #667eea; color: #fff; border: none; padding: 8px 20px; border-radius: 6px; font-size: 14px; cursor: pointer; }
        .filter-bar .btn-reset { background: #f0f0f0; color: #666; border: none; padding: 8px 20px; border-radius: 6px; font-size: 14px; cursor: pointer; text-decoration: none; }
        .clothing-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(250px, 1fr)); gap: 20px; }
        .clothing-card { background: #fff; border-radius: 12px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.06); transition: transform 0.3s, box-shadow 0.3s; }
        .clothing-card:hover { transform: translateY(-4px); box-shadow: 0 8px 24px rgba(0,0,0,0.1); }
        .clothing-card .card-image { width: 100%; height: 200px; background: #f0f0f0; display: flex; align-items: center; justify-content: center; overflow: hidden; cursor: pointer; }
        .clothing-card .card-image img { width: 100%; height: 100%; object-fit: cover; }
        .clothing-card .card-image .no-image { font-size: 48px; color: #ddd; }
        .clothing-card .card-body { padding: 16px; }
        .clothing-card .card-title { font-size: 16px; font-weight: 600; color: #333; margin-bottom: 8px; cursor: pointer; }
        .clothing-card .card-title:hover { color: #667eea; }
        .clothing-card .card-tags { display: flex; gap: 6px; flex-wrap: wrap; margin-bottom: 8px; }
        .clothing-card .tag { background: #f0f0ff; color: #667eea; padding: 3px 10px; border-radius: 12px; font-size: 12px; }
        .clothing-card .card-price { font-size: 18px; color: #ff4d4f; font-weight: 600; margin-bottom: 12px; }
        .clothing-card .card-actions { display: flex; gap: 8px; }
        .clothing-card .card-actions a { padding: 6px 16px; border-radius: 6px; font-size: 13px; text-decoration: none; transition: opacity 0.3s; }
        .btn-edit { background: #667eea; color: #fff; }
        .btn-delete { background: #ff4d4f; color: #fff; }
        .btn-cart { background: #52c41a; color: #fff; }
        .empty-state { text-align: center; padding: 80px 20px; color: #bbb; }
        .empty-state .icon { font-size: 64px; margin-bottom: 16px; }
        .empty-state p { font-size: 16px; margin-bottom: 24px; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    String displayName = loginUser.getUsername() != null ? loginUser.getUsername() : "用户";
    List<Clothing> clothingList = (List<Clothing>) request.getAttribute("clothingList");
    String filterTypeId = (String) request.getAttribute("filterTypeId");
    String filterStyle = (String) request.getAttribute("filterStyle");
    String filterKeyword = (String) request.getAttribute("filterKeyword");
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
        <a href="${pageContext.request.contextPath}/user" style="color:#fff; text-decoration:none;"><span><%= displayName %></span></a>
        <a class="btn-logout" href="${pageContext.request.contextPath}/user?action=logout">退出</a>
    </div>
</div>

<div class="container">
    <div class="page-header">
        <h2>我的衣橱</h2>
        <a href="${pageContext.request.contextPath}/clothing?action=add" class="btn-add">+ 添加衣物</a>
    </div>

    <form class="filter-bar" method="get" action="${pageContext.request.contextPath}/clothing">
        <label>筛选：</label>
        <input type="text" name="keyword" placeholder="搜索名称" value="<%= filterKeyword != null ? filterKeyword : "" %>">
        <select name="typeId">
            <option value="">全部分类</option>
            <option value="1" <%= "1".equals(filterTypeId) ? "selected" : "" %>>衣服</option>
            <option value="2" <%= "2".equals(filterTypeId) ? "selected" : "" %>>帽子</option>
            <option value="3" <%= "3".equals(filterTypeId) ? "selected" : "" %>>鞋</option>
        </select>
        <select name="style">
            <option value="">全部风格</option>
            <option value="休闲" <%= "休闲".equals(filterStyle) ? "selected" : "" %>>休闲</option>
            <option value="时尚" <%= "时尚".equals(filterStyle) ? "selected" : "" %>>时尚</option>
            <option value="正式" <%= "正式".equals(filterStyle) ? "selected" : "" %>>正式</option>
        </select>
        <button type="submit" class="btn-filter">筛选</button>
        <a href="${pageContext.request.contextPath}/clothing" class="btn-reset">重置</a>
    </form>

    <% if (clothingList != null && !clothingList.isEmpty()) { %>
    <div class="clothing-grid">
        <% for (Clothing c : clothingList) { %>
        <div class="clothing-card">
            <a href="${pageContext.request.contextPath}/clothing?action=detail&id=<%= c.getId() %>" class="card-image" style="text-decoration:none;">
                <% if (c.getImage() != null && !c.getImage().isEmpty()) { %>
                <img src="${pageContext.request.contextPath}/<%= c.getImage() %>" alt="<%= c.getClothName() %>">
                <% } else { %>
                <span class="no-image">👔</span>
                <% } %>
            </a>
            <div class="card-body">
                <a href="${pageContext.request.contextPath}/clothing?action=detail&id=<%= c.getId() %>" class="card-title" style="text-decoration:none; color:inherit;"><%= c.getClothName() %></a>
                <div class="card-tags">
                    <span class="tag"><%= c.getTypeId() == 1 ? "衣服" : c.getTypeId() == 2 ? "帽子" : "鞋" %></span>
                    <% if (c.getStyle() != null && !c.getStyle().isEmpty()) { %>
                    <span class="tag"><%= c.getStyle() %></span>
                    <% } %>
                    <% if (c.getSize() != null && !c.getSize().isEmpty()) { %>
                    <span class="tag"><%= c.getSize() %></span>
                    <% } %>
                </div>
                <div class="card-price">&yen;<%= String.format("%.2f", c.getPrice()) %></div>
                <div class="card-actions">
                    <a href="${pageContext.request.contextPath}/cart?action=add&clothesId=<%= c.getId() %>" class="btn-cart">加入购物车</a>
                    <a href="${pageContext.request.contextPath}/clothing?action=edit&id=<%= c.getId() %>" class="btn-edit">编辑</a>
                    <a href="${pageContext.request.contextPath}/clothing?action=delete&id=<%= c.getId() %>" class="btn-delete" onclick="return confirm('确定要删除这件衣物吗？')">删除</a>
                </div>
            </div>
        </div>
        <% } %>
    </div>
    <% } else { %>
    <div class="empty-state">
        <div class="icon">👗</div>
        <p>衣橱还是空的，快来添加你的第一件衣物吧！</p>
        <a href="${pageContext.request.contextPath}/clothing?action=add" class="btn-add">+ 添加衣物</a>
    </div>
    <% } %>
</div>
</body>
</html>
