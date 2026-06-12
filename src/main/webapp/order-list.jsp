<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Order" %>
<%@ page import="com.example.model.OrderItem" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的订单 - 网上衣橱</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.1); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .nav-links { display: flex; align-items: center; gap: 20px; }
        .navbar .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; font-size: 14px; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .btn-logout { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .container { max-width: 900px; margin: 0 auto; padding: 24px; }
        .page-header { margin-bottom: 24px; }
        .page-header h2 { font-size: 24px; color: #333; }
        .order-card { background: #fff; border-radius: 12px; margin-bottom: 16px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); overflow: hidden; }
        .order-header { display: flex; align-items: center; justify-content: space-between; padding: 16px 20px; background: #f8f8f8; border-bottom: 1px solid #f0f0f0; }
        .order-header .order-no { font-size: 14px; color: #666; }
        .order-header .order-time { font-size: 13px; color: #999; }
        .order-status { padding: 4px 12px; border-radius: 12px; font-size: 12px; font-weight: 500; }
        .status-unpaid { background: #fff7e6; color: #fa8c16; }
        .status-paid { background: #e6f7ff; color: #1890ff; }
        .status-shipped { background: #f6ffed; color: #52c41a; }
        .status-completed { background: #f0f0f0; color: #666; }
        .status-cancelled { background: #fff1f0; color: #ff4d4f; }
        .order-items { padding: 16px 20px; }
        .order-item { display: flex; align-items: center; gap: 12px; padding: 8px 0; }
        .order-item .item-img { width: 50px; height: 50px; background: #f0f0f0; border-radius: 8px; display: flex; align-items: center; justify-content: center; overflow: hidden; }
        .order-item .item-img img { width: 100%; height: 100%; object-fit: cover; }
        .order-item .item-img .no-img { font-size: 20px; color: #ddd; }
        .order-item .item-name { flex: 1; font-size: 14px; color: #333; }
        .order-item .item-price { color: #ff4d4f; font-weight: 500; font-size: 14px; }
        .order-footer { display: flex; align-items: center; justify-content: space-between; padding: 16px 20px; border-top: 1px solid #f0f0f0; }
        .order-footer .total { font-size: 15px; color: #333; }
        .order-footer .total .amount { color: #ff4d4f; font-weight: 700; font-size: 18px; margin-left: 4px; }
        .order-footer .actions { display: flex; gap: 8px; }
        .order-footer .btn { padding: 8px 20px; border-radius: 6px; font-size: 13px; text-decoration: none; border: none; cursor: pointer; font-weight: 500; }
        .btn-pay { background: #ff4d4f; color: #fff; }
        .btn-detail { background: #667eea; color: #fff; }
        .btn-cancel { background: #f0f0f0; color: #666; }
        .empty-state { text-align: center; padding: 80px 20px; color: #bbb; }
        .empty-state .icon { font-size: 64px; margin-bottom: 16px; }
        .empty-state p { font-size: 16px; margin-bottom: 24px; }
        .empty-state a { display: inline-block; padding: 12px 32px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: #fff; text-decoration: none; border-radius: 10px; font-size: 16px; font-weight: 600; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    List<Order> orderList = (List<Order>) request.getAttribute("orderList");
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
%>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/">👗 网上衣橱</a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/clothing">我的衣橱</a>
        <a href="${pageContext.request.contextPath}/cart">🛒 购物车</a>
        <a href="${pageContext.request.contextPath}/order">我的订单</a>
    </div>
    <div class="user-info">
        <a href="${pageContext.request.contextPath}/user" style="color:#fff; text-decoration:none;"><span><%= loginUser.getUsername() %></span></a>
        <a class="btn-logout" href="${pageContext.request.contextPath}/user?action=logout">退出</a>
    </div>
</div>

<div class="container">
    <div class="page-header"><h2>我的订单</h2></div>

    <% if (orderList != null && !orderList.isEmpty()) { %>
    <% for (Order o : orderList) { %>
    <div class="order-card">
        <div class="order-header">
            <span class="order-no">订单号：<%= o.getOrderNo() %></span>
            <span class="order-time"><%= o.getCreateTime() != null ? sdf.format(o.getCreateTime()) : "" %></span>
            <span class="order-status
                <%= o.getStatus() == 0 ? "status-unpaid" : o.getStatus() == 1 ? "status-paid" : o.getStatus() == 2 ? "status-shipped" : o.getStatus() == 3 ? "status-completed" : "status-cancelled" %>">
                <%= o.getStatusText() %>
            </span>
        </div>
        <div class="order-items">
            <% if (o.getItems() != null) { for (OrderItem item : o.getItems()) { %>
            <div class="order-item">
                <div class="item-img">
                    <% if (item.getImage() != null && !item.getImage().isEmpty()) { %>
                    <img src="${pageContext.request.contextPath}/<%= item.getImage() %>" alt="">
                    <% } else { %>
                    <span class="no-img">👔</span>
                    <% } %>
                </div>
                <span class="item-name"><%= item.getClothName() %></span>
                <span class="item-price">&yen;<%= String.format("%.2f", item.getPrice()) %> x<%= item.getQuantity() %></span>
            </div>
            <% } } %>
        </div>
        <div class="order-footer">
            <div class="total">共 <%= o.getItems() != null ? o.getItems().size() : 0 %> 件，合计：<span class="amount">&yen;<%= String.format("%.2f", o.getTotalPrice()) %></span></div>
            <div class="actions">
                <% if (o.getStatus() == 0) { %>
                <a href="${pageContext.request.contextPath}/order?action=pay&id=<%= o.getId() %>" class="btn btn-pay">去付款</a>
                <a href="${pageContext.request.contextPath}/order?action=cancel&id=<%= o.getId() %>" class="btn btn-cancel" onclick="return confirm('确定取消此订单？')">取消订单</a>
                <% } %>
                <a href="${pageContext.request.contextPath}/order?action=detail&id=<%= o.getId() %>" class="btn btn-detail">查看详情</a>
            </div>
        </div>
    </div>
    <% } %>
    <% } else { %>
    <div class="empty-state">
        <div class="icon">📦</div>
        <p>暂无订单</p>
        <a href="${pageContext.request.contextPath}/clothing">去逛逛</a>
    </div>
    <% } %>
</div>
</body>
</html>
