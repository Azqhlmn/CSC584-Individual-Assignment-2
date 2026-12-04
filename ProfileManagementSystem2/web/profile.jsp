<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title><c:out value="${profile.name}"/> | Profile Management System</title>
</head>
<body>
<%@ include file="/WEB-INF/jspf/navbar.jspf" %>

<main class="container narrow">

    <c:if test="${param.msg == 'saved'}">
        <div class="alert alert-success"><i class="bi bi-check-circle-fill"></i> Your profile has been saved successfully to the database!</div>
    </c:if>
    <c:if test="${param.msg == 'updated'}">
        <div class="alert alert-success"><i class="bi bi-check-circle-fill"></i> Profile updated successfully.</div>
    </c:if>

    <c:url var="editUrl" value="ProfileServlet"><c:param name="action" value="edit"/><c:param name="id" value="${profile.studentID}"/></c:url>

    <div class="card profile-hero fade-in">
        <div class="hero-banner"></div>
        <div class="hero-body">
            <div class="hero-head">
                <div>
                    <div class="avatar lg"><c:out value="${profile.initials}"/></div>
                    <h1><c:out value="${profile.name}"/></h1>
                    <div class="pc-id"><i class="bi bi-hash"></i><c:out value="${profile.studentID}"/></div>
                </div>
                <div style="display:flex; gap:10px; flex-wrap:wrap;">
                    <a href="${editUrl}" class="btn btn-light"><i class="bi bi-pencil-square"></i> Edit</a>
                    <button type="button" class="btn btn-danger"
                            data-id="${fn:escapeXml(profile.studentID)}" data-name="${fn:escapeXml(profile.name)}"
                            onclick="openDeleteModal(this.dataset.id, this.dataset.name)">
                        <i class="bi bi-trash3"></i> Delete
                    </button>
                </div>
            </div>

            <div class="details">
                <div class="detail">
                    <i class="bi bi-mortarboard"></i>
                    <div><span>Programme</span><strong><c:out value="${profile.programme}"/></strong></div>
                </div>
                <div class="detail">
                    <i class="bi bi-envelope"></i>
                    <div><span>Email</span><strong><a href="mailto:${fn:escapeXml(profile.email)}"><c:out value="${profile.email}"/></a></strong></div>
                </div>
                <div class="detail">
                    <i class="bi bi-person-badge"></i>
                    <div><span>Student ID</span><strong><c:out value="${profile.studentID}"/></strong></div>
                </div>
                <div class="detail">
                    <i class="bi bi-calendar3"></i>
                    <div><span>Joined</span><strong><fmt:formatDate value="${profile.createdAt}" pattern="d MMM yyyy, h:mm a"/></strong></div>
                </div>
            </div>

            <div class="section-title">Hobbies</div>
            <c:choose>
                <c:when test="${not empty profile.hobbyList}">
                    <div class="chips">
                        <c:forEach var="h" items="${profile.hobbyList}"><span class="chip"><c:out value="${h}"/></span></c:forEach>
                    </div>
                </c:when>
                <c:otherwise><p class="hint">No hobbies added.</p></c:otherwise>
            </c:choose>

            <div class="section-title">About Me</div>
            <c:choose>
                <c:when test="${not empty profile.introduction}">
                    <div class="intro-box"><c:out value="${profile.introduction}"/></div>
                </c:when>
                <c:otherwise><p class="hint">No introduction written yet.</p></c:otherwise>
            </c:choose>
        </div>
    </div>

    <div class="form-actions">
        <a href="ProfileServlet?action=list" class="btn btn-light"><i class="bi bi-arrow-left"></i> All Profiles</a>
        <a href="index.html" class="btn btn-primary"><i class="bi bi-plus-lg"></i> Add Another</a>
    </div>
</main>

<%@ include file="/WEB-INF/jspf/deleteModal.jspf" %>
<script src="js/app.js"></script>
</body>
</html>