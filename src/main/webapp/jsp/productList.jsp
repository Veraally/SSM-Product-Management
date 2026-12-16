<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>商品管理</title>
    <style>
        body{margin:20px; font-family:"Microsoft YaHei",Arial,sans-serif; font-size:14px; color:#333;}
        h3{margin:10px 0 15px; color:#1f4e79;}
        table{border-collapse:collapse; width:900px; margin:15px 0;}
        th,td{border:1px solid #ccc; padding:8px 10px; text-align:center;}
        th{background:#eef3fa; color:#1f4e79;}
        tr:nth-child(even){background:#f8fafc;}
        tr:hover{background:#eef6ff;}
        a{text-decoration:none; color:#0066cc; margin:0 5px;}
        a:hover{color:#ff6600;}
        .btn{padding:5px 12px; background:#2d7dcb; color:#fff !important; border-radius:3px; display:inline-block;}
        .btn:hover{background:#1f6cb3; color:#fff !important;}
        .empty{color:#999; padding:20px 0;}
    </style>
</head>
<body>
<h3>商品信息管理</h3>
<a class="btn" href="${pageContext.request.contextPath}/product/toAdd">＋ 新增商品</a>

<table>
    <tr>
        <th>编号</th>
        <th>商品名称</th>
        <th>价格(元)</th>
        <th>库存数量</th>
        <th>商品分类</th>
        <th>上架时间</th>
        <th>操作</th>
    </tr>
    <c:forEach items="${productList}" var="p">
        <tr>
            <td>${p.id}</td>
            <td>${p.goodsName}</td>
            <td>${p.price}</td>
            <td>${p.stock}</td>
            <td>${p.category}</td>
            <td>${p.createTime}</td>
            <td>
                <a href="${pageContext.request.contextPath}/product/toEdit?id=${p.id}">编辑</a>
                <a href="${pageContext.request.contextPath}/product/delete?id=${p.id}"
                   onclick="return confirm('确定删除该商品？')">删除</a>
            </td>
        </tr>
    </c:forEach>
    <c:if test="${empty productList}">
        <tr>
            <td colspan="7" class="empty">暂无商品数据</td>
        </tr>
    </c:if>
</table>
</body>
</html>
