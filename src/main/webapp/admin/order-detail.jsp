<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Order" %>
<%@ page import="com.example.model.OrderItem" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单详情 - 管理后台</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.2); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .nav-links { display: flex; align-items: center; gap: 20px; }
        .navbar .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; font-size: 14px; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .btn-back { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .container { max-width: 700px; margin: 0 auto; padding: 24px; }
        .page-header { margin-bottom: 24px; display: flex; align-items: center; gap: 16px; }
        .page-header h2 { font-size: 24px; color: #333; }
        .page-header .btn-back-link { padding: 8px 16px; background: #f0f0f0; color: #666; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .section { background: #fff; border-radius: 12px; padding: 24px; margin-bottom: 16px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .section h3 { font-size: 16px; color: #333; margin-bottom: 16px; padding-bottom: 12px; border-bottom: 1px solid #f0f0f0; }
        .info-row { display: flex; justify-content: space-between; padding: 8px 0; font-size: 14px; }
        .info-row .label { color: #999; }
        .info-row .value { color: #333; }
        .order-item { display: flex; align-items: center; gap: 12px; padding: 12px 0; border-bottom: 1px solid #f5f5f5; }
        .order-item:last-child { border-bottom: none; }
        .order-item .item-img { width: 50px; height: 50px; background: #f0f0f0; border-radius: 8px; display: flex; align-items: center; justify-content: center; overflow: hidden; }
        .order-item .item-img img { width: 100%; height: 100%; object-fit: cover; }
        .order-item .item-img .no-img { font-size: 20px; color: #ddd; }
        .order-item .item-info { flex: 1; }
        .order-item .item-name { font-size: 14px; color: #333; }
        .order-item .item-qty { font-size: 13px; color: #999; }
        .order-item .item-price { color: #ff4d4f; font-weight: 600; }
        .total-row { margin-top: 16px; padding-top: 16px; border-top: 1px solid #f0f0f0; text-align: right; font-size: 16px; }
        .total-row .amount { font-size: 22px; color: #ff4d4f; font-weight: 700; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null || !loginUser.isAdmin()) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    Order order = (Order) request.getAttribute("order");
    if (order == null) { response.sendRedirect(request.getContextPath() + "/admin/order"); return; }
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
%>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/">⚙ 管理后台</a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin/order">订单管理</a>
        <a href="${pageContext.request.contextPath}/admin/user">用户管理</a>
        <a href="${pageContext.request.contextPath}/clothing">服装管理</a>
    </div>
    <div class="user-info">
        <span><%= loginUser.getUsername() %></span>
        <a class="btn-back" href="${pageContext.request.contextPath}/">返回前台</a>
    </div>
</div>

<div class="container">
    <div class="page-header">
        <h2>订单详情</h2>
        <a href="${pageContext.request.contextPath}/admin/order" class="btn-back-link">返回列表</a>
    </div>

    <div class="section">
        <h3>订单信息</h3>
        <div class="info-row"><span class="label">订单号</span><span class="value"><%= order.getOrderNo() %></span></div>
        <div class="info-row"><span class="label">下单用户</span><span class="value"><%= order.getUser() != null ? order.getUser().getUsername() : "-" %></span></div>
        <div class="info-row"><span class="label">下单时间</span><span class="value"><%= order.getCreateTime() != null ? sdf.format(order.getCreateTime()) : "" %></span></div>
        <div class="info-row"><span class="label">订单状态</span><span class="value"><%= order.getStatusText() %></span></div>
        <div class="info-row"><span class="label">收货地址</span><span class="value"><%= order.getAddress() != null ? order.getAddress() : "" %></span></div>
        <div class="info-row"><span class="label">联系电话</span><span class="value"><%= order.getPhone() != null ? order.getPhone() : "" %></span></div>
    </div>

    <div class="section">
        <h3>商品明细</h3>
        <% if (order.getItems() != null) { for (OrderItem item : order.getItems()) { %>
        <div class="order-item">
            <div class="item-img">
                <% if (item.getImage() != null && !item.getImage().isEmpty()) { %>
                <img src="${pageContext.request.contextPath}/<%= item.getImage() %>" alt="">
                <% } else { %>
                <span class="no-img">👔</span>
                <% } %>
            </div>
            <div class="item-info">
                <div class="item-name"><%= item.getClothName() %></div>
                <div class="item-qty">x<%= item.getQuantity() %> @ &yen;<%= String.format("%.2f", item.getPrice()) %></div>
            </div>
            <div class="item-price">&yen;<%= String.format("%.2f", item.getPrice() * item.getQuantity()) %></div>
        </div>
        <% } } %>
        <div class="total-row">合计：<span class="amount">&yen;<%= String.format("%.2f", order.getTotalPrice()) %></span></div>
    </div>
</div>
</body>
</html>
