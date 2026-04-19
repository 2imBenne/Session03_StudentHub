<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>StudentHub - Danh sách sinh viên</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
<div class="container">
    <div class="page-header">
        <div>
            <h1>StudentHub</h1>
            <p>Hệ thống Quản lý Sinh viên - Danh sách sinh viên</p>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/dashboard">Xem Dashboard</a>
    </div>

    <div class="card">
        <form action="${pageContext.request.contextPath}/students" method="get" class="filters">
            <div class="form-group">
                <label for="search">Tìm theo họ tên</label>
                <input type="text" id="search" name="search" value="${search}" placeholder="Ví dụ: Nguyen">
            </div>

            <div class="form-group">
                <label for="faculty">Lọc theo khoa</label>
                <select id="faculty" name="faculty">
                    <option value="">-- Tất cả khoa --</option>
                    <c:forEach var="item" items="${faculties}">
                        <option value="${item}" ${item == faculty ? 'selected' : ''}>${item}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group action-group">
                <button type="submit" class="btn btn-primary">Áp dụng</button>
                <a class="btn btn-light" href="${pageContext.request.contextPath}/students">Đặt lại</a>
            </div>
        </form>
    </div>

    <div class="toolbar">
        <div>
            <c:if test="${hasFilter}">
                <p class="info-text">Tìm thấy <strong>${resultCount}</strong> sinh viên phù hợp</p>
            </c:if>
            <c:if test="${not hasFilter}">
                <p class="info-text">Tổng số sinh viên hiện có: <strong>${resultCount}</strong></p>
            </c:if>
        </div>

        <div class="sort-links">
            <span>Sắp xếp:</span>
            <a href="${pageContext.request.contextPath}/students?search=${search}&faculty=${faculty}&sortBy=name">Tên A-Z</a>
            <a href="${pageContext.request.contextPath}/students?search=${search}&faculty=${faculty}&sortBy=gpa">GPA cao xuống thấp</a>
        </div>
    </div>

    <div class="card table-card">
        <table>
            <thead>
            <tr>
                <th>STT</th>
                <th>Mã SV</th>
                <th>Họ tên</th>
                <th>Khoa</th>
                <th>Năm nhập học</th>
                <th>GPA</th>
                <th>Trạng thái</th>
                <th>Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty students}">
                    <tr>
                        <td colspan="8" class="empty-state">Không có sinh viên phù hợp.</td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="student" items="${students}" varStatus="loop">
                        <tr>
                            <td>${loop.index + 1}</td>
                            <td>${student.studentCode}</td>
                            <td>${student.fullName}</td>
                            <td>${student.faculty}</td>
                            <td>${student.enrollmentYear}</td>
                            <td>${student.gpa}</td>
                            <td>
                                <span class="status-badge ${student.status.cssClass}">
                                        ${student.status.displayName}
                                </span>
                            </td>
                            <td>
                                <a class="detail-link"
                                   href="${pageContext.request.contextPath}/students/detail?id=${student.id}">
                                    Xem chi tiết
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>