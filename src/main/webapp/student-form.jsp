<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:choose><c:when test="${student != null}">Edit</c:when><c:otherwise>Add</c:otherwise></c:choose> Student - VNRVJIET</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
</head>
<body>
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
                <a href="${pageContext.request.contextPath}/students" class="nav-badge">&#8592; Back to List</a>
            </nav>
        </div>
    </header>
    <main class="main-content">
        <div class="container">
            <div class="form-card">
                <div class="form-header">
                    <h2><c:choose><c:when test="${student != null}">&#9998; Edit Student</c:when><c:otherwise>&#10010; Add New Student</c:otherwise></c:choose></h2>
                    <p class="form-subtitle"><c:choose><c:when test="${student != null}">Update the student's information below</c:when><c:otherwise>Fill in the details to register a new student</c:otherwise></c:choose></p>
                </div>
                <form action="${pageContext.request.contextPath}/students/${student != null ? 'update' : 'insert'}" method="post">
                    <c:if test="${student != null}"><input type="hidden" name="id" value="${student.id}" /></c:if>
                    <div class="form-group">
                        <label for="name"><span class="label-icon">&#128100;</span> Full Name</label>
                        <input type="text" id="name" name="name" value="${student != null ? student.name : ''}" placeholder="e.g. John Doe" required />
                    </div>
                    <div class="form-group">
                        <label for="email"><span class="label-icon">&#9993;</span> Email Address</label>
                        <input type="email" id="email" name="email" value="${student != null ? student.email : ''}" placeholder="e.g. john@vnrvjiet.in" required />
                    </div>
                    <div class="form-group">
                        <label for="course"><span class="label-icon">&#128218;</span> Course</label>
                        <input type="text" id="course" name="course" value="${student != null ? student.course : ''}" placeholder="e.g. Computer Science" required />
                    </div>
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary btn-lg"><c:choose><c:when test="${student != null}">&#10004; Update</c:when><c:otherwise>&#10010; Add Student</c:otherwise></c:choose></button>
                        <a href="${pageContext.request.contextPath}/students" class="btn btn-secondary btn-lg">&#10006; Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </main>
    <footer class="site-footer">
        <div class="footer-inner">
            <div class="footer-brand"><img src="${pageContext.request.contextPath}/images/vnrvjiet-logo.png" alt="VNRVJIET" class="footer-logo" /><span>VNRVJIET - Autonomous Institution</span></div>
            <div class="footer-info"><p>Bachupally, Nizampet (S.O), Hyderabad - 500 090, Telangana, India</p><p>&copy; 2026 VNRVJIET. All rights reserved.</p></div>
            <div class="footer-links"><a href="https://vnrvjiet.ac.in" target="_blank">Official Website</a></div>
        </div>
    </footer>
</body>
</html>
