<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Cart" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>确认订单 - 网上衣橱</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.1); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .btn-logout { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .container { max-width: 700px; margin: 0 auto; padding: 24px; }
        .page-header { margin-bottom: 24px; }
        .page-header h2 { font-size: 24px; color: #333; }
        .section { background: #fff; border-radius: 12px; padding: 24px; margin-bottom: 16px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .section h3 { font-size: 16px; color: #333; margin-bottom: 16px; padding-bottom: 12px; border-bottom: 1px solid #f0f0f0; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; font-size: 14px; color: #555; margin-bottom: 8px; font-weight: 500; }
        .form-group input { width: 100%; padding: 12px 16px; border: 2px solid #e8e8e8; border-radius: 10px; font-size: 15px; outline: none; transition: border-color 0.3s; }
        .form-group input:focus { border-color: #667eea; }
        .error-msg { background: #fff2f0; border: 1px solid #ffccc7; color: #ff4d4f; padding: 10px 14px; border-radius: 8px; font-size: 14px; margin-bottom: 16px; text-align: center; }
        .order-item { display: flex; align-items: center; gap: 12px; padding: 12px 0; border-bottom: 1px solid #f5f5f5; }
        .order-item:last-child { border-bottom: none; }
        .order-item .item-img { width: 50px; height: 50px; background: #f0f0f0; border-radius: 8px; display: flex; align-items: center; justify-content: center; overflow: hidden; }
        .order-item .item-img img { width: 100%; height: 100%; object-fit: cover; }
        .order-item .item-img .no-img { font-size: 20px; color: #ddd; }
        .order-item .item-info { flex: 1; }
        .order-item .item-name { font-size: 14px; color: #333; }
        .order-item .item-qty { font-size: 13px; color: #999; }
        .order-item .item-price { color: #ff4d4f; font-weight: 600; }
        .checkout-footer { background: #fff; border-radius: 12px; padding: 20px 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); display: flex; align-items: center; justify-content: space-between; }
        .checkout-footer .total { font-size: 16px; color: #333; }
        .checkout-footer .total .amount { font-size: 28px; color: #ff4d4f; font-weight: 700; margin-left: 8px; }
        .checkout-footer .btn-submit { padding: 14px 48px; background: linear-gradient(135deg, #ff4d4f 0%, #cf1322 100%); color: #fff; border: none; border-radius: 10px; font-size: 16px; font-weight: 600; cursor: pointer; transition: opacity 0.3s; }
        .checkout-footer .btn-submit:hover { opacity: 0.9; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    List<Cart> cartItems = (List<Cart>) request.getAttribute("cartItems");
    User user = (User) request.getAttribute("user");
    double totalPrice = 0;
    if (cartItems != null) {
        for (Cart c : cartItems) {
            if (c.getClothing() != null) totalPrice += c.getClothing().getPrice() * c.getQuantity();
        }
    }
%>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/">👗 网上衣橱</a>
    <div class="user-info">
        <span><%= loginUser.getUsername() %></span>
        <a class="btn-logout" href="${pageContext.request.contextPath}/user?action=logout">退出</a>
    </div>
</div>

<div class="container">
    <div class="page-header"><h2>确认订单</h2></div>

    <% if (request.getAttribute("error") != null) { %>
    <div class="error-msg">${error}</div>
    <% } %>

    <form method="post" action="${pageContext.request.contextPath}/order">
        <input type="hidden" name="action" value="submit">

        <div class="section">
            <h3>收货信息</h3>
            <div class="form-group">
                <label for="address">收货地址 *</label>
                <input type="text" id="address" name="address" placeholder="请输入收货地址"
                       value="<%= user != null && user.getAddress() != null ? user.getAddress() : "" %>" required>
            </div>
            <div class="form-group">
                <label for="phone">手机号 *</label>
                <input type="text" id="phone" name="phone" placeholder="请输入手机号"
                       value="<%= user != null && user.getPhone() != null ? user.getPhone() : "" %>" required>
            </div>
        </div>

        <div class="section">
            <h3>商品清单</h3>
            <% if (cartItems != null) { for (Cart c : cartItems) { %>
            <div class="order-item">
                <div class="item-img">
                    <% if (c.getClothing() != null && c.getClothing().getImage() != null && !c.getClothing().getImage().isEmpty()) { %>
                    <img src="${pageContext.request.contextPath}/<%= c.getClothing().getImage() %>" alt="">
                    <% } else { %>
                    <span class="no-img">👔</span>
                    <% } %>
                </div>
                <div class="item-info">
                    <div class="item-name"><%= c.getClothing() != null ? c.getClothing().getClothName() : "未知商品" %></div>
                    <div class="item-qty">x<%= c.getQuantity() %></div>
                </div>
                <div class="item-price">&yen;<%= c.getClothing() != null ? String.format("%.2f", c.getClothing().getPrice() * c.getQuantity()) : "0.00" %></div>
            </div>
            <% } } %>
        </div>

        <div class="checkout-footer">
            <div class="total">应付总额：<span class="amount">&yen;<%= String.format("%.2f", totalPrice) %></span></div>
            <button type="submit" class="btn-submit">提交订单</button>
        </div>
    </form>
</div>
</body>
</html>
