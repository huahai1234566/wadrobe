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
    <title>订单详情 - 网上衣橱</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.1); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .btn-logout { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .container { max-width: 700px; margin: 0 auto; padding: 24px; }
        .page-header { margin-bottom: 24px; display: flex; align-items: center; gap: 16px; }
        .page-header h2 { font-size: 24px; color: #333; }
        .page-header .btn-back { padding: 8px 16px; background: #f0f0f0; color: #666; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .section { background: #fff; border-radius: 12px; padding: 24px; margin-bottom: 16px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .section h3 { font-size: 16px; color: #333; margin-bottom: 16px; padding-bottom: 12px; border-bottom: 1px solid #f0f0f0; }
        .info-row { display: flex; justify-content: space-between; padding: 8px 0; font-size: 14px; }
        .info-row .label { color: #999; }
        .info-row .value { color: #333; }
        .status-badge { display: inline-block; padding: 4px 12px; border-radius: 12px; font-size: 13px; font-weight: 500; }
        .status-unpaid { background: #fff7e6; color: #fa8c16; }
        .status-paid { background: #e6f7ff; color: #1890ff; }
        .status-shipped { background: #f6ffed; color: #52c41a; }
        .status-completed { background: #f0f0f0; color: #666; }
        .status-cancelled { background: #fff1f0; color: #ff4d4f; }
        .order-item { display: flex; align-items: center; gap: 12px; padding: 12px 0; border-bottom: 1px solid #f5f5f5; }
        .order-item:last-child { border-bottom: none; }
        .order-item .item-img { width: 60px; height: 60px; background: #f0f0f0; border-radius: 8px; display: flex; align-items: center; justify-content: center; overflow: hidden; }
        .order-item .item-img img { width: 100%; height: 100%; object-fit: cover; }
        .order-item .item-img .no-img { font-size: 24px; color: #ddd; }
        .order-item .item-info { flex: 1; }
        .order-item .item-name { font-size: 15px; color: #333; margin-bottom: 4px; }
        .order-item .item-qty { font-size: 13px; color: #999; }
        .order-item .item-price { color: #ff4d4f; font-weight: 600; font-size: 15px; }
        .detail-footer { display: flex; align-items: center; justify-content: space-between; }
        .detail-footer .total { font-size: 16px; color: #333; }
        .detail-footer .total .amount { font-size: 24px; color: #ff4d4f; font-weight: 700; margin-left: 8px; }
        .detail-footer .actions { display: flex; gap: 8px; }
        .btn { padding: 10px 24px; border-radius: 8px; font-size: 14px; text-decoration: none; border: none; cursor: pointer; font-weight: 500; }
        .btn-pay { background: #ff4d4f; color: #fff; }
        .btn-receive { background: #52c41a; color: #fff; }
        .btn-cancel { background: #f0f0f0; color: #666; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    Order order = (Order) request.getAttribute("order");
    if (order == null) { response.sendRedirect(request.getContextPath() + "/order"); return; }
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
%>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/">👗 网上衣橱</a>
    <div class="user-info">
        <span><%= loginUser.getUsername() %></span>
        <a class="btn-logout" href="${pageContext.request.contextPath}/user?action=logout">退出</a>
    </div>
</div>

<div class="container">
    <div class="page-header">
        <h2>订单详情</h2>
        <a href="${pageContext.request.contextPath}/order" class="btn-back">返回订单列表</a>
    </div>

    <div class="section">
        <h3>订单信息</h3>
        <div class="info-row"><span class="label">订单号</span><span class="value"><%= order.getOrderNo() %></span></div>
        <div class="info-row"><span class="label">下单时间</span><span class="value"><%= order.getCreateTime() != null ? sdf.format(order.getCreateTime()) : "" %></span></div>
        <div class="info-row"><span class="label">订单状态</span><span class="value"><span class="status-badge
            <%= order.getStatus() == 0 ? "status-unpaid" : order.getStatus() == 1 ? "status-paid" : order.getStatus() == 2 ? "status-shipped" : order.getStatus() == 3 ? "status-completed" : "status-cancelled" %>">
            <%= order.getStatusText() %></span></span></div>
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
                <div class="item-qty">x<%= item.getQuantity() %></div>
            </div>
            <div class="item-price">&yen;<%= String.format("%.2f", item.getPrice() * item.getQuantity()) %></div>
        </div>
        <% } } %>
        <div class="detail-footer" style="margin-top: 16px; padding-top: 16px; border-top: 1px solid #f0f0f0;">
            <div class="total">合计：<span class="amount">&yen;<%= String.format("%.2f", order.getTotalPrice()) %></span></div>
            <div class="actions">
                <% if (order.getStatus() == 0) { %>
                <a href="${pageContext.request.contextPath}/order?action=pay&id=<%= order.getId() %>" class="btn btn-pay">去付款</a>
                <a href="${pageContext.request.contextPath}/order?action=cancel&id=<%= order.getId() %>" class="btn btn-cancel" onclick="return confirm('确定取消此订单？')">取消订单</a>
                <% } else if (order.getStatus() == 2) { %>
                <a href="${pageContext.request.contextPath}/order?action=receive&id=<%= order.getId() %>" class="btn btn-receive" onclick="return confirm('确认已收到商品？')">确认收货</a>
                <% } %>
            </div>
        </div>
    </div>
</div>
</body>
</html>
