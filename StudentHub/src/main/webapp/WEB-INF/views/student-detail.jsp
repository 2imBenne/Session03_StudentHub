<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>StudentHub - Chi tiết sinh viên</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
<div class="container narrow-container">
    <div class="page-header">
        <div>
            <h1>Chi tiết sinh viên</h1>
            <p>Xem đầy đủ thông tin của sinh viên</p>
        </div>
        <a class="btn btn-light" href="${pageContext.request.contextPath}/students">Quay lại danh sách</a>
    </div>

    <div class="card detail-card">
        <div class="detail-row">
            <span>ID</span>
            <strong>${student.id}</strong>
        </div>
        <div class="detail-row">
            <span>Họ tên</span>
            <strong>${student.fullName}</strong>
        </div>
        <div class="detail-row">
            <span>Mã sinh viên</span>
            <strong>${student.studentCode}</strong>
        </div>
        <div class="detail-row">
            <span>Khoa</span>
            <strong>${student.faculty}</strong>
        </div>
        <div class="detail-row">
            <span>Năm nhập học</span>
            <strong>${student.enrollmentYear}</strong>
        </div>
        <div class="detail-row">
            <span>GPA</span>
            <strong>${student.gpa}</strong>
        </div>
        <div class="detail-row">
            <span>Trạng thái</span>
            <strong class="status-badge ${student.status.cssClass}">
                ${student.status.displayName}
            </strong>
        </div>
    </div>
</div>
</body>
</html>