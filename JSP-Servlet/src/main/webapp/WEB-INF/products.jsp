<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách Sản phẩm | Multi-Language Demo</title>
    <style>
        table, th, td { border: 1px solid black; border-collapse: collapse; padding: 8px; }
        .lang-selector a { margin-right: 10px; text-decoration: none; }
        .active-lang { font-weight: bold; color: blue; }
    </style>
</head>
<body>

    <h1>Danh Sách Sản Phẩm</h1>

    <div class="lang-selector">
        <strong>Ngôn ngữ:</strong>
        <c:forEach var="lang" items="${languages}">
            <a href="products?lang=${lang.languageId}"
               class="${lang.languageId eq currentLang ? 'active-lang' : ''}">
               ${lang.languageId} (${lang.languageName})
            </a>
        </c:forEach>
    </div>

    <c:if test="${not empty errorMessage}">
        <p style="color: red;">${errorMessage}</p>
    </c:if>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Tên Sản phẩm</th>
                <th>Mô tả</th>
                <th>Giá (Price)</th>
                <th>Danh mục</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="product" items="${products}">
                <tr>
                    <td>${product.productId}</td>
                    <td><c:out value="${product.productName}" /></td>
                    <td><c:out value="${product.productDescription}" /></td>
                    
                    <td>${product.price}</td>
                    
                    <td><c:out value="${product.productCategory.categoryName}" /></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <p><a href="products?action=add">Thêm Sản phẩm mới</a></p>

</body>
</html>