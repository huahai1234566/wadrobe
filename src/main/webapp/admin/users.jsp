<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理 - 管理后台</title>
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
        .container { max-width: 1000px; margin: 0 auto; padding: 24px; }
        .page-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; }
        .page-header h2 { font-size: 24px; color: #333; }
        .search-bar { display: flex; gap: 8px; }
        .search-bar input { padding: 8px 14px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; outline: none; width: 200px; }
        .search-bar input:focus { border-color: #667eea; }
        .search-bar button { padding: 8px 16px; background: #667eea; color: #fff; border: none; border-radius: 6px; font-size: 14px; cursor: pointer; }
        .user-table { width: 100%; background: #fff; border-radius: 12px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.06); border-collapse: collapse; }
        .user-table th { background: #f8f8f8; padding: 14px 16px; text-align: left; font-size: 14px; color: #666; font-weight: 500; }
        .user-table td { padding: 14px 16px; border-top: 1px solid #f0f0f0; font-size: 14px; color: #333; }
        .role-tag { display: inline-block; padding: 2px 10px; border-radius: 10px; font-size: 12px; }
        .role-admin { background: #fff7e6; color: #fa8c16; }
        .role-user { background: #f0f0ff; color: #667eea; }
        .btn-delete { background: #ff4d4f; color: #fff; border: none; padding: 5px 14px; border-radius: 5px; font-size: 12px; cursor: pointer; }
        .btn-delete:hover { opacity: 0.8; }
        .empty-state { text-align: center; padding: 60px; color: #bbb; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null || !loginUser.isAdmin()) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    List<User> userList = (List<User>) request.getAttribute("userList");
    String keyword = (String) request.getAttribute("keyword");
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
%>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/">⚙ 管理后台</a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin/order">订单管理</a>
        <a href="${pageContext.request.contextPath}/admin/user" class="active">用户管理</a>
        <a href="${pageContext.request.contextPath}/clothing">服装管理</a>
    </div>
    <div class="user-info">
        <span><%= loginUser.getUsername() %></span>
        <a class="btn-back" href="${pageContext.request.contextPath}/">返回前台</a>
    </div>
</div>

<div class="container">
    <div class="page-header">
        <h2>用户管理</h2>
        <form class="search-bar" method="get" action="${pageContext.request.contextPath}/admin/user">
            <input type="text" name="keyword" placeholder="搜索用户名" value="<%= keyword != null ? keyword : "" %>">
            <button type="submit">搜索</button>
        </form>
    </div>

    <% if (userList != null && !userList.isEmpty()) { %>
    <table class="user-table">
        <thead>
        <tr>
            <th>ID</th>
            <th>用户名</th>
            <th>学号</th>
            <th>手机号</th>
            <th>地址</th>
            <th>角色</th>
            <th>注册时间</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <% for (User u : userList) { %>
        <tr>
            <td><%= u.getId() %></td>
            <td><%= u.getUsername() %></td>
            <td><%= u.getStudentId() != null ? u.getStudentId() : "-" %></td>
            <td><%= u.getPhone() != null ? u.getPhone() : "-" %></td>
            <td><%= u.getAddress() != null ? u.getAddress() : "-" %></td>
            <td><span class="role-tag <%= u.isAdmin() ? "role-admin" : "role-user" %>"><%= u.isAdmin() ? "管理员" : "普通用户" %></span></td>
            <td><%= u.getCreateTime() != null ? sdf.format(u.getCreateTime()) : "" %></td>
            <td>
                <% if (!u.getId().equals(loginUser.getId())) { %>
                <a href="${pageContext.request.contextPath}/admin/user?action=delete&id=<%= u.getId() %>" class="btn-delete" onclick="return confirm('确定删除此用户？')">删除</a>
                <% } else { %>
                <span style="color:#ccc;">-</span>
                <% } %>
            </td>
        </tr>
        <% } %>
        </tbody>
    </table>
    <% } else { %>
    <div class="empty-state">暂无用户数据</div>
    <% } %>
</div>
</body>
</html>
