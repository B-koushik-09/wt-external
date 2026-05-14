<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management System - VNRVJIET</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
</head>
<body>

    <!-- ===== HEADER ===== -->
    <header class="site-header">
        <div class="header-inner">
            <div class="brand">
                <img src="${pageContext.request.contextPath}/images/vnrvjiet-logo.png" alt="VNRVJIET Logo" class="brand-logo" />
                <div class="brand-text">
                    <span class="brand-name">VNRVJIET</span>
                    <span class="brand-full">Vallurupalli Nageswara Rao Vignana Jyothi Institute of Engineering &amp; Technology</span>
                </div>
            </div>
            <nav class="header-nav">
                <span class="nav-badge">Student Portal</span>
            </nav>
        </div>
    </header>

    <!-- ===== HERO ===== -->
    <section class="hero">
        <div class="hero-content">
            <h1>Student Management System</h1>
            <p>Manage, track and organize all student records efficiently</p>
        </div>
    </section>

    <!-- ===== MAIN CONTENT ===== -->
    <main class="main-content">
        <div class="container">

            <!-- Stats Bar -->
            <div class="stats-bar">
                <div class="stat-card">
                    <span class="stat-number">${studentList.size()}</span>
                    <span class="stat-label">Total Students</span>
                </div>
                <div class="stat-card">
                    <span class="stat-icon">&#128218;</span>
                    <span class="stat-label">Active Records</span>
                </div>
                <a href="${pageContext.request.contextPath}/students/new" class="btn btn-primary btn-lg">
                    &#10010; Add New Student
                </a>
            </div>

            <!-- Table -->
            <div class="table-card">
                <div class="table-header">
                    <h2>&#127891; Student Records</h2>
                </div>
                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Course</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="student" items="${studentList}">
                                <tr>
                                    <td><span class="id-badge">${student.id}</span></td>
                                    <td class="name-cell">
                                        <div class="avatar">${student.name.substring(0,1)}</div>
                                        ${student.name}
                                    </td>
                                    <td><span class="email-text">${student.email}</span></td>
                                    <td><span class="course-tag">${student.course}</span></td>
                                    <td class="actions-cell">
                                        <a href="${pageContext.request.contextPath}/students/edit?id=${student.id}"
                                           class="btn btn-edit" title="Edit">&#9998; Edit</a>
                                        <a href="${pageContext.request.contextPath}/students/delete?id=${student.id}"
                                           class="btn btn-delete" title="Delete"
                                           onclick="return confirm('Are you sure you want to delete this student?');">
                                           &#128465; Delete</a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty studentList}">
                                <tr>
                                    <td colspan="5" class="empty-state">
                                        <div class="empty-icon">&#128218;</div>
                                        <p>No students found. Click "Add New Student" to get started!</p>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </main>

    <!-- ===== FOOTER ===== -->
    <footer class="site-footer">
        <div class="footer-inner">
            <div class="footer-brand">
                <img src="${pageContext.request.contextPath}/images/vnrvjiet-logo.png" alt="VNRVJIET" class="footer-logo" />
                <span>VNRVJIET - Autonomous Institution</span>
            </div>
            <div class="footer-info">
                <p>Bachupally, Nizampet (S.O), Hyderabad - 500 090, Telangana, India</p>
                <p>&copy; 2026 VNRVJIET. Student Management System. All rights reserved.</p>
            </div>
            <div class="footer-links">
                <a href="https://vnrvjiet.ac.in" target="_blank">Official Website</a>
            </div>
        </div>
    </footer>

</body>
</html>
