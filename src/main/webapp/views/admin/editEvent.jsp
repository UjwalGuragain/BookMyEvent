<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 1:02 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/views/common/header.jsp" %>
<%@ include file="/views/common/navbar.jsp" %>

<main class="page-shell">
    <section class="page-hero full-bleed">
        <div class="page-hero-title">Edit Event</div>
        <div class="page-hero-subtitle">Update event details, pricing, and availability.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-hero btn-hero-white">Manage Events</a>
            <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-hero btn-hero-outline">Reports</a>
        </div>
    </section>

    <div class="admin-callout">
        <div>
            <strong>Editing Tip:</strong> Update availability and pricing carefully to avoid conflicts.
        </div>
        <span class="admin-tag">Update</span>
    </div>

    <div class="page-actions">
        <h2 class="page-title" style="margin-bottom:0;">&#9998; Edit Event</h2>
        <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-outline">&#8592; Back to Events</a>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-error">&#10060; ${error}</div>
    </c:if>

    <c:if test="${not empty event}">
        <div class="form-section">
            <form action="${pageContext.request.contextPath}/admin/events/edit" method="post"
                  enctype="multipart/form-data" onsubmit="return validateEventForm()">
                <input type="hidden" name="eventId" value="${event.eventId}">
                <input type="hidden" name="currentImagePath" value="${event.imagePath}">

                <div class="form-section-title">&#127917; Event Information</div>

                <div class="form-group">
                    <label for="title">Event Title *</label>
                    <input type="text" id="title" name="title" value="${event.title}" required>
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description">${event.description}</textarea>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="categoryId">Category *</label>
                        <select id="categoryId" name="categoryId" required>
                            <option value="">-- Select Category --</option>
                            <c:forEach var="cat" items="${categories}">
                                <option value="${cat.categoryId}"
                                    ${cat.categoryId == event.categoryId ? 'selected' : ''}>
                                        ${cat.categoryName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="location">Location *</label>
                        <input type="text" id="location" name="location" value="${event.location}" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="eventDate">Event Date *</label>
                        <input type="date" id="eventDate" name="eventDate" value="${event.eventDate}" required>
                    </div>
                    <div class="form-group">
                        <label for="eventTime">Event Time *</label>
                        <input type="time" id="eventTime" name="eventTime" value="${event.eventTime}" required>
                    </div>
                </div>

                <div class="form-section-title" style="margin-top:8px;">&#128176; Pricing &amp; Capacity</div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="ticketPrice">Ticket Price (NPR) *</label>
                        <input type="number" id="ticketPrice" name="ticketPrice"
                               value="${event.ticketPrice}" min="1" step="0.01" required>
                    </div>
                    <div class="form-group">
                        <label for="totalSeats">Total Seats *</label>
                        <input type="number" id="totalSeats" name="totalSeats"
                               value="${event.totalSeats}" min="1" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="status">Status *</label>
                        <select id="status" name="status" required>
                            <option value="ACTIVE"    ${event.status == 'ACTIVE'    ? 'selected' : ''}>Active</option>
                            <option value="CANCELLED" ${event.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="imageFile">Update Event Image</label>
                        <input type="file" id="imageFile" name="imageFile" accept="image/*">
                        <small class="text-muted">
                            Leave blank to keep the current image: <strong>${event.imagePath}</strong>
                        </small>
                    </div>
                </div>

                <div style="display:flex;gap:12px;margin-top:8px;">
                    <button type="submit" class="btn btn-primary">&#10003; Save Changes</button>
                    <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-outline">Cancel</a>
                </div>
            </form>
        </div>
    </c:if>

    <c:if test="${empty event}">
        <div class="alert alert-error">Event not found.</div>
    </c:if>

    <div class="admin-panel">
        <h3 class="card-title" style="margin-bottom:8px;">Publishing Notes</h3>
        <p class="text-muted">Keep dates and times accurate to prevent booking issues.</p>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/validation.js"></script>
<%@ include file="/views/common/footer.jsp" %>
