<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 12:59 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ include file="/views/common/header.jsp" %>
<%@ include file="/views/common/navbar.jsp" %>
<main class="error-page">
    <section class="error-card">
        <div class="error-code">${pageContext.errorData.statusCode}</div>
        <div class="error-title">Oops! Something went wrong.</div>
        <p class="error-message">
            ${pageContext.errorData.statusCode == 404 ? 'The page you are looking for does not exist.' : 'An internal error occurred. Please try again.'}
        </p>
        <div class="error-actions">
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-primary">Go to Home</a>
            <a href="${pageContext.request.contextPath}/pages/contact" class="btn btn-outline">Contact Support</a>
        </div>
    </section>
    <aside class="error-illustration">
        <h3>Need a quick way back?</h3>
        <p class="text-muted">Browse the latest events or check your bookings once you are back on track.</p>
        <div class="inline-actions mt-4">
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-outline">Browse Events</a>
            <a href="${pageContext.request.contextPath}/user/booking/history" class="btn btn-primary">My Bookings</a>
        </div>
    </aside>
</main>
<%@ include file="/views/common/footer.jsp" %>
