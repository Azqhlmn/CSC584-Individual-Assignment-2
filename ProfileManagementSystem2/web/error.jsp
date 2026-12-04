<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <title>Database Error | Profile Management System</title>
</head>
<body>
<%@ include file="/WEB-INF/jspf/navbar.jspf" %>
<main class="container narrow">
    <div class="empty fade-in">
        <i class="bi bi-database-exclamation" style="color:#fca5a5"></i>
        <h3>Could not connect to the database</h3>
        <p>Make sure Java DB is running and the <strong>StudentProfilesDB</strong> database and <strong>Profile</strong> table exist.</p>
        <p class="hint"><c:out value="${errorMessage}"/></p>
        <a href="index.html" class="btn btn-primary"><i class="bi bi-house"></i> Back to Home</a>
    </div>
</main>
</body>
</html>