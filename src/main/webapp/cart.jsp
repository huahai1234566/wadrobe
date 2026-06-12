<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Cart" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>购物车 - 网上衣橱</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.1); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .nav-links { display: flex; align-items: center; gap: 20px; }
        .navbar .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; font-size: 14px; }
        .navbar .nav-links a:hover { color: #fff; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .btn-logout { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .container { max-width: 900px; margin: 0 auto; padding: 24px; }
        .page-header { margin-bottom: 24px; }
        .page-header h2 { font-size: 24px; color: #333; }
        .cart-table { width: 100%; background: #fff; border-radius: 12px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.06); border-collapse: collapse; }
        .cart-table th { background: #f8f8f8; padding: 14px 16px; text-align: left; font-size: 14px; color: #666; font-weight: 500; }
        .cart-table td { padding: 16px; border-top: 1px solid #f0f0f0; vertical-align: middle; }
        .cart-table .product-info { display: flex; align-items: center; gap: 12px; }
        .cart-table .product-img { width: 60px; height: 60px; background: #f0f0f0; border-radius: 8px; display: flex; align-items: center; justify-content: center; overflow: hidden; }
        .cart-table .product-img img { width: 100%; height: 100%; object-fit: cover; }
        .cart-table .product-img .no-img { font-size: 24px; color: #ddd; }
        .cart-table .product-name { font-size: 15px; color: #333; font-weight: 500; }
        .cart-table .price { color: #ff4d4f; font-weight: 600; font-size: 15px; }
        .qty-control { display: flex; align-items: center; gap: 8px; }
        .qty-control button { width: 28px; height: 28px; border: 1px solid #ddd; border-radius: 6px; background: #fff; cursor: pointer; font-size: 16px; display: flex; align-items: center; justify-content: center; }
        .qty-control button:hover { border-color: #667eea; }
        .qty-control span { font-size: 15px; min-width: 24px; text-align: center; }
        .btn-remove { color: #ff4d4f; text-decoration: none; font-size: 13px; }
        .btn-remove:hover { text-decoration: underline; }
        .cart-footer { background: #fff; border-radius: 12px; padding: 20px 24px; margin-top: 16px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); display: flex; align-items: center; justify-content: space-between; }
        .cart-footer .total { font-size: 16px; color: #333; }
        .cart-footer .total .amount { font-size: 24px; color: #ff4d4f; font-weight: 700; margin-left: 8px; }
        .cart-footer .btn-checkout { padding: 12px 40px; background: linear-gradient(135deg, #ff4d4f 0%, #cf1322 100%); color: #fff; border: none; border-radius: 10px; font-size: 16px; font-weight: 600; cursor: pointer; text-decoration: none; transition: opacity 0.3s; }
        .cart-footer .btn-checkout:hover { opacity: 0.9; }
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
    List<Cart> cartList = (List<Cart>) request.getAttribute("cartList");
    double totalPrice = 0;
    if (cartList != null) {
        for (Cart c : cartList) {
            if (c.getClothing() != null) totalPrice += c.getClothing().getPrice() * c.getQuantity();
        }
    }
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
    <div class="page-header"><h2>我的购物车</h2></div>

    <% if (cartList != null && !cartList.isEmpty()) { %>
    <table class="cart-table">
        <thead>
        <tr>
            <th>商品信息</th>
            <th>单价</th>
            <th>数量</th>
            <th>小计</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <% for (Cart c : cartList) { %>
        <tr>
            <td>
                <div class="product-info">
                    <div class="product-img">
                        <% if (c.getClothing() != null && c.getClothing().getImage() != null && !c.getClothing().getImage().isEmpty()) { %>
                        <img src="${pageContext.request.contextPath}/<%= c.getClothing().getImage() %>" alt="">
                        <% } else { %>
                        <span class="no-img">👔</span>
                        <% } %>
                    </div>
                    <span class="product-name"><%= c.getClothing() != null ? c.getClothing().getClothName() : "未知商品" %></span>
                </div>
            </td>
            <td class="price">&yen;<%= c.getClothing() != null ? String.format("%.2f", c.getClothing().getPrice()) : "0.00" %></td>
            <td>
                <form method="post" action="${pageContext.request.contextPath}/cart" style="display:inline;">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="cartId" value="<%= c.getId() %>">
                    <div class="qty-control">
                        <button type="submit" name="quantity" value="<%= c.getQuantity() - 1 %>">-</button>
                        <span><%= c.getQuantity() %></span>
                        <button type="submit" name="quantity" value="<%= c.getQuantity() + 1 %>">+</button>
                    </div>
                </form>
            </td>
            <td class="price">&yen;<%= c.getClothing() != null ? String.format("%.2f", c.getClothing().getPrice() * c.getQuantity()) : "0.00" %></td>
            <td><a href="${pageContext.request.contextPath}/cart?action=delete&id=<%= c.getId() %>" class="btn-remove" onclick="return confirm('确定移除此商品？')">移除</a></td>
        </tr>
        <% } %>
        </tbody>
    </table>
    <div class="cart-footer">
        <div class="total">共 <%= cartList.size() %> 件商品，合计：<span class="amount">&yen;<%= String.format("%.2f", totalPrice) %></span></div>
        <a href="${pageContext.request.contextPath}/order?action=checkout" class="btn-checkout">去结算</a>
    </div>
    <% } else { %>
    <div class="empty-state">
        <div class="icon">🛒</div>
        <p>购物车还是空的，去逛逛吧！</p>
        <a href="${pageContext.request.contextPath}/clothing">去逛逛</a>
    </div>
    <% } %>
</div>
</body>
</html>
