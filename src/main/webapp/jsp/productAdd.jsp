<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>新增商品</title>
    <style>
        body{margin:30px; font-family:"Microsoft YaHei",Arial,sans-serif; font-size:14px; color:#333;}
        h3{margin:10px 0 20px; color:#1f4e79;}
        .form-item{margin:12px 0; display:flex; align-items:center;}
        .form-item label{width:90px; text-align:right; margin-right:10px;}
        .form-item input{padding:6px 8px; border:1px solid #ccc; border-radius:3px; width:260px;}
        .form-item input:focus{border-color:#2d7dcb; outline:none;}
        button{padding:7px 20px; background:#2d7dcb; color:#fff; border:none; border-radius:3px; cursor:pointer;}
        button:hover{background:#1f6cb3;}
        a{text-decoration:none; color:#0066cc; margin-left:15px;}
        .tip{color:#999; font-size:12px; margin-left:10px;}
    </style>
</head>
<body>
<h3>新增商品</h3>
<form action="${pageContext.request.contextPath}/product/add" method="post">
    <div class="form-item">
        <label>商品名称：</label>
        <input type="text" name="goodsName" required placeholder="请输入商品名称">
    </div>
    <div class="form-item">
        <label>商品价格：</label>
        <input type="number" name="price" step="0.01" min="0" required placeholder="如 99.90">
    </div>
    <div class="form-item">
        <label>库存数量：</label>
        <input type="number" name="stock" min="0" required placeholder="如 100">
    </div>
    <div class="form-item">
        <label>商品分类：</label>
        <input type="text" name="category" placeholder="如 数码配件">
    </div>
    <div class="form-item">
        <label>上架时间：</label>
        <input type="text" name="createTime" value="${product.createTime}">
        <span class="tip">格式：yyyy-MM-dd HH:mm:ss，留空默认当前时间</span>
    </div>
    <div class="form-item" style="margin-top:20px;">
        <button type="submit">提交保存</button>
        <a href="${pageContext.request.contextPath}/product/list">返回列表</a>
    </div>
</form>
</body>
</html>
