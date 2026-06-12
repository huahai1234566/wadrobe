<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>注册 - 网上衣橱</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { min-height: 100vh; display: flex; align-items: center; justify-content: center; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .register-container { background: #fff; border-radius: 16px; box-shadow: 0 20px 60px rgba(0,0,0,0.15); padding: 48px 40px; width: 420px; max-width: 90vw; }
        .register-header { text-align: center; margin-bottom: 36px; }
        .register-header .logo { font-size: 48px; margin-bottom: 8px; }
        .register-header h1 { font-size: 24px; color: #333; font-weight: 600; }
        .register-header p { color: #999; font-size: 14px; margin-top: 6px; }
        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; font-size: 14px; color: #555; margin-bottom: 8px; font-weight: 500; }
        .form-group label .required { color: #ff4d4f; margin-left: 2px; }
        .form-group input { width: 100%; padding: 12px 16px; border: 2px solid #e8e8e8; border-radius: 10px; font-size: 15px; transition: border-color 0.3s; outline: none; }
        .form-group input:focus { border-color: #667eea; }
        .form-group input::placeholder { color: #bbb; }
        .error-msg { background: #fff2f0; border: 1px solid #ffccc7; color: #ff4d4f; padding: 10px 14px; border-radius: 8px; font-size: 14px; margin-bottom: 20px; text-align: center; }
        .btn-register { width: 100%; padding: 14px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: #fff; border: none; border-radius: 10px; font-size: 16px; font-weight: 600; cursor: pointer; transition: opacity 0.3s, transform 0.2s; }
        .btn-register:hover { opacity: 0.9; transform: translateY(-1px); }
        .login-link { text-align: center; margin-top: 16px; }
        .login-link a { color: #667eea; text-decoration: none; font-size: 14px; }
        .login-link a:hover { text-decoration: underline; }
    </style>
</head>
<body>
<div class="register-container">
    <div class="register-header">
        <div class="logo">👗</div>
        <h1>注册账号</h1>
        <p>加入网上衣橱，管理你的穿搭</p>
    </div>

    <% if (request.getAttribute("error") != null) { %>
    <div class="error-msg">${error}</div>
    <% } %>

    <form method="post" action="${pageContext.request.contextPath}/register">
        <div class="form-group">
            <label for="username">用户名 <span class="required">*</span></label>
            <input type="text" id="username" name="username" placeholder="请输入用户名"
                   value="${username != null ? username : ''}" required>
        </div>
        <div class="form-group">
            <label for="studentId">学号 <span class="required">*</span></label>
            <input type="text" id="studentId" name="studentId" placeholder="请输入学号"
                   value="${studentId != null ? studentId : ''}" required>
        </div>
        <div class="form-group">
            <label for="password">密码 <span class="required">*</span></label>
            <input type="password" id="password" name="password" placeholder="请输入密码" required>
        </div>
        <div class="form-group">
            <label for="confirmPassword">确认密码 <span class="required">*</span></label>
            <input type="password" id="confirmPassword" name="confirmPassword" placeholder="请再次输入密码" required>
        </div>
        <div class="form-group">
            <label for="phone">手机号 <span class="required">*</span></label>
            <input type="text" id="phone" name="phone" placeholder="请输入手机号" pattern="^1[3-9]\d{9}$"
                   title="请输入正确的11位手机号"
                   value="${phone != null ? phone : ''}" required>
        </div>
        <div class="form-group">
            <label for="address">收货地址</label>
            <input type="text" id="address" name="address" placeholder="请输入收货地址"
                   value="${address != null ? address : ''}">
        </div>
        <button type="submit" class="btn-register" onclick="return validateForm()">注 册</button>
    </form>

    <div class="login-link">
        <a href="${pageContext.request.contextPath}/login">已有账号？去登录</a>
    </div>
</div>
<script>
function validateForm() {
    var phone = document.getElementById('phone').value.trim();
    if (phone && !/^1[3-9]\d{9}$/.test(phone)) {
        alert('请输入正确的11位手机号');
        return false;
    }
    return true;
}
</script>
</body>
</html>
