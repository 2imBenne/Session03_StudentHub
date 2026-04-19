<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>StudentHub - Không tìm thấy sinh viên</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
<div class="container narrow-container">
    <div class="card empty-card">
        <h1>Không tìm thấy sinh viên</h1>
        <p>Không có sinh viên nào với ID = <strong>${studentId}</strong>.</p>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/students">Quay lại danh sách</a>
    </div>
</div>
</body>
</html>