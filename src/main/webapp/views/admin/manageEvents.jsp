<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 1:01 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="/views/common/header.jsp" %>
<%@ include file="/views/common/navbar.jsp" %>

<main class="page-shell">
    <section class="page-hero full-bleed">
        <div class="page-hero-title">Manage Events</div>
        <div class="page-hero-subtitle">Create, update, and track all active events.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/admin/events/add" class="btn btn-hero btn-hero-white">Add Event</a>
            <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-hero btn-hero-outline">View Reports</a>
        </div>
    </section>

    <div class="admin-strip">
        <div class="admin-strip-card">
            <h4>Total Events</h4>
            <p class="text-muted">${events.size()} events in catalog</p>
        </div>
        <div class="admin-strip-card">
            <h4>Inventory</h4>
            <p class="text-muted">Track seat availability and pricing</p>
        </div>
        <div class="admin-strip-card">
            <h4>Quality</h4>
            <p class="text-muted">Keep descriptions and media updated</p>
        </div>
    </div>

    <div class="admin-callout">
        <div>
            <strong>Tip:</strong> Update event images and descriptions to boost conversions.
        </div>
        <span class="admin-tag">Best Practice</span>
    </div>

    <div class="page-actions">
        <h2 class="page-title" style="margin-bottom:0;">&#127917; Manage Events</h2>
        <a href="${pageContext.request.contextPath}/admin/events/add" class="btn btn-primary">
            &#43; Add New Event
        </a>
    </div>

    <c:if test="${not empty success}">
        <div class="alert alert-success">&#10003; ${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-error">&#10060; ${error}</div>
    </c:if>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>#ID</th>
                <th>Title</th>
                <th>Category</th>
                <th>Date</th>
                <th>Location</th>
                <th>Price (NPR)</th>
                <th>Seats</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty events}">
                    <tr>
                        <td colspan="9" class="text-left" style="padding:40px;color:var(--text-muted);">
                            No events found. <a href="${pageContext.request.contextPath}/admin/events/add">Add one now.</a>
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="event" items="${events}">
                        <tr>
                            <td>${event.eventId}</td>
                            <td><strong>${event.title}</strong></td>
                            <td><span class="badge">${event.categoryName}</span></td>
                            <td>&#128197; ${event.eventDate}</td>
                            <td>&#128205; ${event.location}</td>
                            <td><fmt:formatNumber value="${event.ticketPrice}" pattern="#,##0.00"/></td>
                            <td>
                                    ${event.availableSeats} / ${event.totalSeats}
                                <c:if test="${event.availableSeats == 0}">
                                    <span class="badge badge-danger">Sold Out</span>
                                </c:if>
                            </td>
                            <td>
                                    <span class="status-badge ${event.status == 'ACTIVE' ? 'status-active' : 'status-cancelled'}">
                                            ${event.status}
                                    </span>
                            </td>
                            <td>
                                <div class="table-actions">
                                    <a href="${pageContext.request.contextPath}/admin/events/edit?id=${event.eventId}"
                                       class="btn btn-sm btn-outline">&#9998; Edit</a>
                                    <a href="${pageContext.request.contextPath}/admin/events/delete?id=${event.eventId}"
                                       class="btn btn-sm btn-danger"
                                       data-confirm="Delete '${event.title}'? This cannot be undone.">
                                        &#128465; Delete
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</main>

<%@ include file="/views/common/footer.jsp" %>