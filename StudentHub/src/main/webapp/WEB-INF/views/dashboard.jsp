<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>StudentHub - Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
<div class="container">
    <div class="page-header">
        <div>
            <h1>Dashboard Tổng quan</h1>
            <p>Thống kê tình hình học tập toàn nhóm</p>
        </div>
        <a class="btn btn-light" href="${pageContext.request.contextPath}/students">Quay lại danh sách</a>
    </div>

    <div class="stats-grid">
        <div class="card stat-card">
            <p class="stat-title">Tổng số sinh viên</p>
            <h2>${stats.totalStudents}</h2>
        </div>
        <div class="card stat-card">
            <p class="stat-title">GPA trung bình</p>
            <h2>
                <fmt:formatNumber value="${stats.averageGpa}" minFractionDigits="2" maxFractionDigits="2"/>
            </h2>
        </div>
        <div class="card stat-card">
            <p class="stat-title">Thủ khoa</p>
            <h2>${stats.topStudent.fullName}</h2>
            <p>${stats.topStudent.studentCode} - GPA ${stats.topStudent.gpa}</p>
        </div>
    </div>

    <div class="card">
        <h3>Tỷ lệ sinh viên theo trạng thái</h3>
        <table>
            <thead>
            <tr>
                <th>Trạng thái</th>
                <th>Tỷ lệ (%)</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="entry" items="${stats.statusPercentages}">
                <tr>
                    <td>${entry.key}</td>
                    <td>
                        <fmt:formatNumber value="${entry.value}" minFractionDigits="2" maxFractionDigits="2"/>%
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>