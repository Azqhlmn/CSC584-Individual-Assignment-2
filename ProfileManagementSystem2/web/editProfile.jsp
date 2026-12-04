<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Edit Profile | Profile Management System</title>
</head>
<body>
<%@ include file="/WEB-INF/jspf/navbar.jspf" %>

<c:url var="viewUrl" value="ProfileServlet"><c:param name="action" value="view"/><c:param name="id" value="${profile.studentID}"/></c:url>

<main class="container narrow">
    <div class="page-header fade-in">
        <div>
            <div class="eyebrow"><i class="bi bi-pencil-square"></i> Edit Profile</div>
            <h1>Update <c:out value="${profile.name}"/></h1>
            <p>Make your changes and save. The Student ID cannot be changed.</p>
        </div>
    </div>

    <c:if test="${param.msg == 'invalid'}">
        <div class="alert alert-danger"><i class="bi bi-exclamation-triangle-fill"></i> Some fields are missing or invalid. Please check and try again.</div>
    </c:if>

    <form id="editForm" class="card fade-in" action="ProfileServlet" method="POST" novalidate>
        <input type="hidden" name="action" value="update">

        <div class="form-grid">
            <div class="form-group">
                <label for="studentID">Student ID</label>
                <div class="input-wrap">
                    <input type="text" id="studentID" name="studentID" value="${fn:escapeXml(profile.studentID)}" readonly>
                    <i class="bi bi-lock"></i>
                </div>
            </div>

            <div class="form-group">
                <label for="name">Full Name <span class="req">*</span></label>
                <div class="input-wrap">
                    <input type="text" id="name" name="name" maxlength="100" value="${fn:escapeXml(profile.name)}" required>
                    <i class="bi bi-person"></i>
                </div>
            </div>

            <div class="form-group">
                <label for="programme">Programme <span class="req">*</span></label>
                <div class="input-wrap">
                    <input type="text" id="programme" name="programme" maxlength="100" list="programmeList" value="${fn:escapeXml(profile.programme)}" required>
                    <i class="bi bi-mortarboard"></i>
                </div>
                <datalist id="programmeList">
                    <option value="CDCS230 - Computer Science">
                    <option value="CDCS240 - Information Systems Engineering">
                    <option value="CDCS251 - Netcentric Computing">
                    <option value="CDCS253 - Multimedia Computing">
                    <option value="CDCS266 - Information Technology">
                    <option value="CDIM262 - Information Systems Management">
                </datalist>
            </div>

            <div class="form-group">
                <label for="email">Email <span class="req">*</span></label>
                <div class="input-wrap">
                    <input type="email" id="email" name="email" maxlength="100" value="${fn:escapeXml(profile.email)}" required>
                    <i class="bi bi-envelope"></i>
                </div>
            </div>

            <div class="form-group full">
                <label for="hobbies">Hobbies</label>
                <div class="input-wrap">
                    <input type="text" id="hobbies" name="hobbies" maxlength="255" value="${fn:escapeXml(profile.hobbies)}" placeholder="Separate with commas">
                    <i class="bi bi-heart"></i>
                </div>
                <div id="hobbyPreview" class="chip-preview"></div>
            </div>

            <div class="form-group full">
                <label for="introduction">Short Introduction</label>
                <div class="input-wrap textarea">
                    <textarea id="introduction" name="introduction" maxlength="500" data-counter="introCount"><c:out value="${profile.introduction}"/></textarea>
                    <i class="bi bi-chat-quote"></i>
                </div>
                <div id="introCount" class="char-count"></div>
            </div>
        </div>

        <div class="form-actions">
            <a href="${viewUrl}" class="btn btn-light"><i class="bi bi-x-lg"></i> Cancel</a>
            <button type="submit" class="btn btn-primary"><i class="bi bi-check2-circle"></i> Save Changes</button>
        </div>
    </form>
</main>

<div id="toast" class="toast"><i></i><span class="toast-text"></span></div>
<footer>CSC584 Individual Assignment 2 &middot; Profile Management System</footer>

<script src="js/app.js"></script>
<script>
    initCounters();
    initHobbyPreview();
    initValidation('editForm');
</script>
</body>
</html>