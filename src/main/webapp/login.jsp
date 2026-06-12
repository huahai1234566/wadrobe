<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>网上衣橱 - 登录</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { min-height: 100vh; display: flex; align-items: center; justify-content: center; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .login-container { background: #fff; border-radius: 16px; box-shadow: 0 20px 60px rgba(0,0,0,0.15); padding: 48px 40px; width: 420px; max-width: 90vw; }
        .login-header { text-align: center; margin-bottom: 36px; }
        .login-header .logo { font-size: 48px; margin-bottom: 8px; }
        .login-header h1 { font-size: 24px; color: #333; font-weight: 600; }
        .login-header p { color: #999; font-size: 14px; margin-top: 6px; }
        .login-tabs { display: flex; margin-bottom: 28px; background: #f5f5f5; border-radius: 10px; padding: 4px; }
        .login-tabs .tab { flex: 1; padding: 10px; text-align: center; border-radius: 8px; font-size: 14px; font-weight: 500; cursor: pointer; transition: all 0.3s; color: #999; border: none; background: transparent; }
        .login-tabs .tab.active { background: #fff; color: #667eea; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; font-size: 14px; color: #555; margin-bottom: 8px; font-weight: 500; }
        .form-group input { width: 100%; padding: 12px 16px; border: 2px solid #e8e8e8; border-radius: 10px; font-size: 15px; transition: border-color 0.3s; outline: none; }
        .form-group input:focus { border-color: #667eea; }
        .form-group input::placeholder { color: #bbb; }
        .error-msg { background: #fff2f0; border: 1px solid #ffccc7; color: #ff4d4f; padding: 10px 14px; border-radius: 8px; font-size: 14px; margin-bottom: 20px; text-align: center; }
        .success-msg { background: #f6ffed; border: 1px solid #b7eb8f; color: #52c41a; padding: 10px 14px; border-radius: 8px; font-size: 14px; margin-bottom: 20px; text-align: center; }
        .btn-login { width: 100%; padding: 14px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: #fff; border: none; border-radius: 10px; font-size: 16px; font-weight: 600; cursor: pointer; transition: opacity 0.3s, transform 0.2s; }
        .btn-login:hover { opacity: 0.9; transform: translateY(-1px); }
        .footer-text { text-align: center; margin-top: 24px; color: #bbb; font-size: 13px; }
        .register-link { text-align: center; margin-top: 16px; }
        .register-link a { color: #667eea; text-decoration: none; font-size: 14px; }
        .register-link a:hover { text-decoration: underline; }
    </style>
</head>
<body>
<%
    String currentLoginType = request.getAttribute("loginType") != null
            ? (String) request.getAttribute("loginType")
            : request.getParameter("loginType");
    if (currentLoginType == null || currentLoginType.isEmpty()) currentLoginType = "user";
    boolean isAdminLogin = "admin".equals(currentLoginType);
%>
<div class="login-container">
    <div class="login-header">
        <div class="logo">👗</div>
        <h1>网上衣橱</h1>
        <p><%= isAdminLogin ? "管理后台登录" : "用户登录" %></p>
    </div>

    <div class="login-tabs">
        <button class="tab <%= !isAdminLogin ? "active" : "" %>" onclick="switchTab('user')">用户登录</button>
        <button class="tab <%= isAdminLogin ? "active" : "" %>" onclick="switchTab('admin')">管理员登录</button>
    </div>

    <% if ("1".equals(request.getParameter("registered"))) { %>
    <div class="success-msg">注册成功，请登录</div>
    <% } %>
    <% if (request.getAttribute("error") != null) { %>
    <div class="error-msg">${error}</div>
    <% } %>

    <form method="post" action="${pageContext.request.contextPath}/login" id="loginForm">
        <input type="hidden" name="loginType" id="loginType" value="<%= currentLoginType %>">
        <div class="form-group">
            <label for="loginId">手机号 / 学号</label>
            <input type="text" id="loginId" name="loginId" placeholder="请输入手机号或学号"
                   value="${loginId != null ? loginId : ''}" required>
        </div>
        <div class="form-group">
            <label for="password">密码</label>
            <input type="password" id="password" name="password" placeholder="请输入密码" required>
        </div>
        <button type="submit" class="btn-login">登 录</button>
    </form>

    <% if (!isAdminLogin) { %>
    <div class="register-link">
        <a href="${pageContext.request.contextPath}/register">还没有账号？立即注册</a>
    </div>
    <% } %>
    <div class="footer-text">Wardrobe &copy; 2026</div>
</div>

<script>
function switchTab(type) {
    document.getElementById('loginType').value = type;
    var tabs = document.querySelectorAll('.tab');
    tabs.forEach(function(t) { t.classList.remove('active'); });
    if (type === 'user') {
        tabs[0].classList.add('active');
        document.querySelector('.login-header p').textContent = '用户登录';
        document.querySelector('.register-link').style.display = 'block';
    } else {
        tabs[1].classList.add('active');
        document.querySelector('.login-header p').textContent = '管理后台登录';
        var regLink = document.querySelector('.register-link');
        if (regLink) regLink.style.display = 'none';
    }
}
</script>
</body>
</html>
