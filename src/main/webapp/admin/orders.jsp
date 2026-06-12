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
    <title>订单管理 - 管理后台</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.2); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .nav-links { display: flex; align-items: center; gap: 20px; }
        .navbar .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; font-size: 14px; }
        .navbar .nav-links a:hover, .navbar .nav-links a.active { color: #fff; border-bottom: 2px solid #667eea; padding-bottom: 2px; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .btn-back { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .container { max-width: 1100px; margin: 0 auto; padding: 24px; }
        .page-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; }
        .page-header h2 { font-size: 24px; color: #333; }
        .filter-bar { display: flex; gap: 8px; }
        .filter-bar a { padding: 6px 16px; border-radius: 6px; font-size: 13px; text-decoration: none; background: #f0f0f0; color: #666; }
        .filter-bar a.active { background: #667eea; color: #fff; }
        .order-table { width: 100%; background: #fff; border-radius: 12px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.06); border-collapse: collapse; }
        .order-table th { background: #f8f8f8; padding: 14px 16px; text-align: left; font-size: 14px; color: #666; font-weight: 500; }
        .order-table td { padding: 14px 16px; border-top: 1px solid #f0f0f0; font-size: 14px; color: #333; }
        .status-badge { display: inline-block; padding: 3px 10px; border-radius: 10px; font-size: 12px; }
        .status-unpaid { background: #fff7e6; color: #fa8c16; }
        .status-paid { background: #e6f7ff; color: #1890ff; }
        .status-shipped { background: #f6ffed; color: #52c41a; }
        .status-completed { background: #f0f0f0; color: #666; }
        .status-cancelled { background: #fff1f0; color: #ff4d4f; }
        .btn { padding: 5px 14px; border-radius: 5px; font-size: 12px; text-decoration: none; border: none; cursor: pointer; }
        .btn-ship { background: #52c41a; color: #fff; }
        .btn-detail { background: #667eea; color: #fff; }
        .empty-state { text-align: center; padding: 60px; color: #bbb; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null || !loginUser.isAdmin()) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    List<Order> orderList = (List<Order>) request.getAttribute("orderList");
    String filterStatus = (String) request.getAttribute("filterStatus");
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
%>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/">⚙ 管理后台</a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin/order" class="active">订单管理</a>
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
        <h2>订单管理</h2>
        <div class="filter-bar">
            <a href="${pageContext.request.contextPath}/admin/order" class="<%= filterStatus == null ? "active" : "" %>">全部</a>
            <a href="${pageContext.request.contextPath}/admin/order?status=0" class="<%= "0".equals(filterStatus) ? "active" : "" %>">待付款</a>
            <a href="${pageContext.request.contextPath}/admin/order?status=1" class="<%= "1".equals(filterStatus) ? "active" : "" %>">已付款</a>
            <a href="${pageContext.request.contextPath}/admin/order?status=2" class="<%= "2".equals(filterStatus) ? "active" : "" %>">已发货</a>
            <a href="${pageContext.request.contextPath}/admin/order?status=3" class="<%= "3".equals(filterStatus) ? "active" : "" %>">已完成</a>
        </div>
    </div>

    <% if (orderList != null && !orderList.isEmpty()) { %>
    <table class="order-table">
        <thead>
        <tr>
            <th>订单号</th>
            <th>用户</th>
            <th>商品</th>
            <th>金额</th>
            <th>状态</th>
            <th>下单时间</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <% for (Order o : orderList) { %>
        <tr>
            <td><%= o.getOrderNo() %></td>
            <td><%= o.getUser() != null ? o.getUser().getUsername() : "-" %></td>
            <td>
                <% if (o.getItems() != null) { for (OrderItem item : o.getItems()) { %>
                <div style="font-size:13px;"><%= item.getClothName() %> x<%= item.getQuantity() %></div>
                <% } } %>
            </td>
            <td style="color:#ff4d4f; font-weight:600;">&yen;<%= String.format("%.2f", o.getTotalPrice()) %></td>
            <td><span class="status-badge
                <%= o.getStatus() == 0 ? "status-unpaid" : o.getStatus() == 1 ? "status-paid" : o.getStatus() == 2 ? "status-shipped" : o.getStatus() == 3 ? "status-completed" : "status-cancelled" %>">
                <%= o.getStatusText() %></span></td>
            <td><%= o.getCreateTime() != null ? sdf.format(o.getCreateTime()) : "" %></td>
            <td>
                <a href="${pageContext.request.contextPath}/admin/order?action=detail&id=<%= o.getId() %>" class="btn btn-detail">详情</a>
                <% if (o.getStatus() == 1) { %>
                <a href="${pageContext.request.contextPath}/admin/order?action=ship&id=<%= o.getId() %>" class="btn btn-ship" onclick="return confirm('确认发货？')">发货</a>
                <% } %>
            </td>
        </tr>
        <% } %>
        </tbody>
    </table>
    <% } else { %>
    <div class="empty-state">暂无订单</div>
    <% } %>
</div>
</body>
</html>
