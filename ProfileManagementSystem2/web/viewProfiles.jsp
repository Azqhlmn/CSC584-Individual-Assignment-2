<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>All Profiles | Profile Management System</title>
</head>
<body>
<%@ include file="/WEB-INF/jspf/navbar.jspf" %>

<main class="container">
    <div class="page-header fade-in">
        <div>
            <div class="eyebrow"><i class="bi bi-people"></i> Directory</div>
            <h1>Student Profiles</h1>
            <p>Search, filter, edit and manage every profile stored in the database.</p>
        </div>
        <a href="index.html" class="btn btn-primary"><i class="bi bi-plus-lg"></i> Add Profile</a>
    </div>

    <!-- STATS -->
    <div class="stats fade-in">
        <div class="stat">
            <div class="stat-icon purple"><i class="bi bi-people-fill"></i></div>
            <div><strong>${totalCount}</strong><span>Total profiles</span></div>
        </div>
        <div class="stat">
            <div class="stat-icon pink"><i class="bi bi-mortarboard-fill"></i></div>
            <div><strong>${fn:length(programmes)}</strong><span>Programmes</span></div>
        </div>
        <div class="stat">
            <div class="stat-icon green"><i class="bi bi-funnel-fill"></i></div>
            <div><strong>${fn:length(profiles)}</strong><span>Showing now</span></div>
        </div>
    </div>

    <!-- SEARCH & FILTER -->
    <div class="toolbar fade-in">
        <form action="ProfileServlet" method="GET">
            <input type="hidden" name="action" value="list">

            <select name="searchBy" class="no-icon" title="Search by">
                <option value="all"  ${param.searchBy == 'all'  ? 'selected' : ''}>ID or Name</option>
                <option value="id"   ${param.searchBy == 'id'   ? 'selected' : ''}>Student ID</option>
                <option value="name" ${param.searchBy == 'name' ? 'selected' : ''}>Name</option>
            </select>

            <div class="input-wrap">
                <input type="text" name="keyword" value="${fn:escapeXml(param.keyword)}" placeholder="Search profiles...">
                <i class="bi bi-search"></i>
            </div>

            <div class="input-wrap">
                <select name="programme">
                    <option value="">All programmes</option>
                    <c:forEach var="prog" items="${programmes}">
                        <option value="${fn:escapeXml(prog)}" ${param.programme == prog ? 'selected' : ''}>
                            <c:out value="${prog}"/>
                        </option>
                    </c:forEach>
                </select>
                <i class="bi bi-mortarboard"></i>
            </div>

            <div class="input-wrap">
                <input type="text" name="hobby" value="${fn:escapeXml(param.hobby)}" placeholder="Filter by hobby">
                <i class="bi bi-heart"></i>
            </div>

            <div class="toolbar-actions">
                <button type="submit" class="btn btn-primary"><i class="bi bi-sliders"></i> Apply</button>
                <a href="ProfileServlet?action=list" class="btn btn-light" title="Reset"><i class="bi bi-x-lg"></i></a>
            </div>
        </form>
    </div>

    <!-- LIST HEADER -->
    <div class="list-head">
        <div>
            <h2>Results <span>(${fn:length(profiles)} found)</span></h2>
            <div class="active-filters">
                <c:if test="${not empty param.keyword}"><span class="filter-tag"><i class="bi bi-search"></i> "<c:out value='${param.keyword}'/>"</span></c:if>
                <c:if test="${not empty param.programme}"><span class="filter-tag"><i class="bi bi-mortarboard"></i> <c:out value="${param.programme}"/></span></c:if>
                <c:if test="${not empty param.hobby}"><span class="filter-tag"><i class="bi bi-heart"></i> <c:out value="${param.hobby}"/></span></c:if>
            </div>
        </div>
        <div class="view-toggle">
            <button type="button" data-view="cards" onclick="setView('cards')"><i class="bi bi-grid-3x3-gap"></i> Cards</button>
            <button type="button" data-view="table" onclick="setView('table')"><i class="bi bi-list-ul"></i> Table</button>
        </div>
    </div>

    <c:choose>
        <c:when test="${empty profiles}">
            <div class="empty fade-in">
                <i class="bi bi-person-x"></i>
                <h3>No profiles found</h3>
                <c:choose>
                    <c:when test="${totalCount > 0}">
                        <p>Try a different keyword or clear the filters.</p>
                        <a href="ProfileServlet?action=list" class="btn btn-light"><i class="bi bi-x-lg"></i> Clear filters</a>
                    </c:when>
                    <c:otherwise>
                        <p>The database is empty. Be the first to add a profile!</p>
                        <a href="index.html" class="btn btn-primary"><i class="bi bi-plus-lg"></i> Add Profile</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:when>
        <c:otherwise>
            <!-- CARD VIEW -->
            <div id="cardView" class="grid">
                <c:forEach var="p" items="${profiles}">
                    <c:url var="viewUrl" value="ProfileServlet"><c:param name="action" value="view"/><c:param name="id" value="${p.studentID}"/></c:url>
                    <c:url var="editUrl" value="ProfileServlet"><c:param name="action" value="edit"/><c:param name="id" value="${p.studentID}"/></c:url>
                    <div class="profile-card">
                        <div class="pc-top">
                            <div class="avatar"><c:out value="${p.initials}"/></div>
                            <div>
                                <h3><c:out value="${p.name}"/></h3>
                                <div class="pc-id"><i class="bi bi-hash"></i><c:out value="${p.studentID}"/></div>
                            </div>
                        </div>
                        <span class="badge"><i class="bi bi-mortarboard"></i><c:out value="${p.programme}"/></span>
                        <div class="pc-email"><i class="bi bi-envelope"></i><c:out value="${p.email}"/></div>
                        <c:if test="${not empty p.introduction}">
                            <p class="pc-intro"><c:out value="${p.introduction}"/></p>
                        </c:if>
                        <c:if test="${not empty p.hobbyList}">
                            <div class="chips">
                                <c:forEach var="h" items="${p.hobbyList}"><span class="chip"><c:out value="${h}"/></span></c:forEach>
                            </div>
                        </c:if>
                        <div class="pc-actions">
                            <a href="${viewUrl}" class="btn btn-icon view" title="View"><i class="bi bi-eye"></i></a>
                            <a href="${editUrl}" class="btn btn-icon edit" title="Edit"><i class="bi bi-pencil-square"></i></a>
                            <button type="button" class="btn btn-icon delete" title="Delete"
                                    data-id="${fn:escapeXml(p.studentID)}" data-name="${fn:escapeXml(p.name)}"
                                    onclick="openDeleteModal(this.dataset.id, this.dataset.name)">
                                <i class="bi bi-trash3"></i>
                            </button>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <!-- TABLE VIEW -->
            <div id="tableView" class="table-wrap hidden">
                <table>
                    <thead>
                        <tr>
                            <th>Student</th>
                            <th>Student ID</th>
                            <th>Programme</th>
                            <th>Email</th>
                            <th>Hobbies</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${profiles}">
                            <c:url var="viewUrl" value="ProfileServlet"><c:param name="action" value="view"/><c:param name="id" value="${p.studentID}"/></c:url>
                            <c:url var="editUrl" value="ProfileServlet"><c:param name="action" value="edit"/><c:param name="id" value="${p.studentID}"/></c:url>
                            <tr>
                                <td>
                                    <div class="td-person">
                                        <div class="avatar"><c:out value="${p.initials}"/></div>
                                        <strong><c:out value="${p.name}"/></strong>
                                    </div>
                                </td>
                                <td><c:out value="${p.studentID}"/></td>
                                <td><span class="badge"><c:out value="${p.programme}"/></span></td>
                                <td><c:out value="${p.email}"/></td>
                                <td>
                                    <div class="chips">
                                        <c:forEach var="h" items="${p.hobbyList}"><span class="chip"><c:out value="${h}"/></span></c:forEach>
                                    </div>
                                </td>
                                <td>
                                    <div class="td-actions">
                                        <a href="${viewUrl}" class="btn btn-icon view" title="View"><i class="bi bi-eye"></i></a>
                                        <a href="${editUrl}" class="btn btn-icon edit" title="Edit"><i class="bi bi-pencil-square"></i></a>
                                        <button type="button" class="btn btn-icon delete" title="Delete"
                                                data-id="${fn:escapeXml(p.studentID)}" data-name="${fn:escapeXml(p.name)}"
                                                onclick="openDeleteModal(this.dataset.id, this.dataset.name)">
                                            <i class="bi bi-trash3"></i>
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</main>

<%@ include file="/WEB-INF/jspf/deleteModal.jspf" %>

<script src="js/app.js"></script>
<script>
    initViewToggle();
    staggerCards();
    <c:choose>
        <c:when test="${param.msg == 'deleted'}">showToast('Profile deleted successfully.', 'success');</c:when>
        <c:when test="${param.msg == 'notfound'}">showToast('Profile not found.', 'danger');</c:when>
    </c:choose>
</script>
</body>
</html>