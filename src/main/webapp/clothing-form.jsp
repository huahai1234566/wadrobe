<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Clothing" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加衣物 - 网上衣橱</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 12px rgba(0,0,0,0.1); }
        .navbar .brand { color: #fff; font-size: 20px; font-weight: 600; text-decoration: none; }
        .navbar .user-info { display: flex; align-items: center; gap: 12px; color: #fff; }
        .navbar .btn-logout { background: rgba(255,255,255,0.2); color: #fff; border: 1px solid rgba(255,255,255,0.4); padding: 6px 16px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .container { max-width: 600px; margin: 0 auto; padding: 24px; }
        .form-card { background: #fff; border-radius: 16px; padding: 36px 32px; box-shadow: 0 4px 16px rgba(0,0,0,0.06); }
        .form-card h2 { font-size: 22px; color: #333; margin-bottom: 28px; text-align: center; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; font-size: 14px; color: #555; margin-bottom: 8px; font-weight: 500; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 10px 14px; border: 2px solid #e8e8e8; border-radius: 8px; font-size: 14px; outline: none; transition: border-color 0.3s; }
        .form-group input:focus, .form-group select:focus, .form-group textarea:focus { border-color: #667eea; }
        .form-group textarea { resize: vertical; min-height: 80px; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .error-msg { background: #fff2f0; border: 1px solid #ffccc7; color: #ff4d4f; padding: 10px 14px; border-radius: 8px; font-size: 14px; margin-bottom: 20px; text-align: center; }
        .image-upload { border: 2px dashed #e8e8e8; border-radius: 8px; padding: 24px; text-align: center; cursor: pointer; transition: border-color 0.3s; position: relative; }
        .image-upload:hover { border-color: #667eea; }
        .image-upload input[type="file"] { position: absolute; inset: 0; opacity: 0; cursor: pointer; }
        .image-upload .upload-icon { font-size: 36px; margin-bottom: 8px; }
        .image-upload .upload-text { font-size: 14px; color: #999; }
        .image-preview { max-width: 200px; max-height: 200px; margin: 12px auto 0; display: none; border-radius: 8px; }
        .current-image { max-width: 200px; max-height: 200px; margin: 12px auto 0; display: block; border-radius: 8px; }
        .form-actions { display: flex; gap: 12px; margin-top: 28px; }
        .btn-submit { flex: 1; padding: 12px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: #fff; border: none; border-radius: 8px; font-size: 15px; font-weight: 600; cursor: pointer; transition: opacity 0.3s; }
        .btn-submit:hover { opacity: 0.9; }
        .btn-cancel { flex: 1; padding: 12px; background: #f0f0f0; color: #666; border: none; border-radius: 8px; font-size: 15px; cursor: pointer; text-decoration: none; text-align: center; }
    </style>
</head>
<body>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    Clothing clothing = (Clothing) request.getAttribute("clothing");
    boolean isEdit = clothing != null;
    String pageTitle = isEdit ? "编辑衣物" : "添加衣物";
%>
<div class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/">👗 网上衣橱</a>
    <div class="user-info">
        <a class="btn-logout" href="${pageContext.request.contextPath}/login">退出</a>
    </div>
</div>

<div class="container">
    <div class="form-card">
        <h2><%= pageTitle %></h2>

        <% if (request.getAttribute("error") != null) { %>
        <div class="error-msg">${error}</div>
        <% } %>

        <form method="post" action="${pageContext.request.contextPath}/clothing" enctype="multipart/form-data">
            <input type="hidden" name="action" value="<%= isEdit ? "edit" : "add" %>">
            <% if (isEdit) { %>
            <input type="hidden" name="id" value="<%= clothing.getId() %>">
            <% } %>

            <div class="form-group">
                <label for="clothName">衣物名称 *</label>
                <input type="text" id="clothName" name="clothName" placeholder="如：连衣裙" required
                       value="<%= isEdit ? clothing.getClothName() : "" %>">
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="typeId">分类 *</label>
                    <select id="typeId" name="typeId" required>
                        <option value="">请选择分类</option>
                        <option value="1" <%= isEdit && clothing.getTypeId() == 1 ? "selected" : "" %>>衣服</option>
                        <option value="2" <%= isEdit && clothing.getTypeId() == 2 ? "selected" : "" %>>帽子</option>
                        <option value="3" <%= isEdit && clothing.getTypeId() == 3 ? "selected" : "" %>>鞋</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="style">风格</label>
                    <input type="text" id="style" name="style" placeholder="如：休闲"
                           value="<%= isEdit && clothing.getStyle() != null ? clothing.getStyle() : "" %>">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="size">尺码</label>
                    <input type="text" id="size" name="size" placeholder="如：M / L / 42 / 均码"
                           value="<%= isEdit && clothing.getSize() != null ? clothing.getSize() : "" %>">
                </div>
                <div class="form-group">
                    <label for="price">价格</label>
                    <input type="number" id="price" name="price" step="0.01" min="0" placeholder="如：299.00"
                           value="<%= isEdit ? clothing.getPrice() : "" %>">
                </div>
            </div>

            <div class="form-group">
                <label>图片</label>
                <div class="image-upload" id="uploadArea">
                    <div class="upload-icon">📷</div>
                    <div class="upload-text">点击或拖拽上传图片（最大 5MB）</div>
                    <input type="file" name="image" accept="image/*" onchange="previewImage(this)">
                </div>
                <% if (isEdit && clothing.getImage() != null && !clothing.getImage().isEmpty()) { %>
                <img class="current-image" id="currentImage" src="${pageContext.request.contextPath}/<%= clothing.getImage() %>" alt="当前图片">
                <% } %>
                <img class="image-preview" id="imagePreview" alt="预览">
            </div>

            <div class="form-actions">
                <a href="${pageContext.request.contextPath}/clothing" class="btn-cancel">取消</a>
                <button type="submit" class="btn-submit"><%= isEdit ? "保存修改" : "添加衣物" %></button>
            </div>
        </form>
    </div>
</div>

<script>
function previewImage(input) {
    var preview = document.getElementById('imagePreview');
    var current = document.getElementById('currentImage');
    if (input.files && input.files[0]) {
        var reader = new FileReader();
        reader.onload = function(e) {
            preview.src = e.target.result;
            preview.style.display = 'block';
            if (current) current.style.display = 'none';
        };
        reader.readAsDataURL(input.files[0]);
    }
}
</script>
</body>
</html>
