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
        <div class="page-hero-title">Add New Event</div>
        <div class="page-hero-subtitle">Create a new event with pricing, seats, and media details.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-hero btn-hero-white">Manage Events</a>
            <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-hero btn-hero-outline">Reports</a>
        </div>
    </section>

    <div class="admin-callout">
        <div>
            <strong>Publishing Checklist:</strong> Confirm pricing, date/time, and image filename.
        </div>
        <span class="admin-tag">Required</span>
    </div>

    <div class="page-actions">
        <h2 class="page-title" style="margin-bottom:0;">&#43; Add New Event</h2>
        <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-outline">&#8592; Back to Events</a>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-error">&#10060; ${error}</div>
    </c:if>

    <div class="form-section">
        <form action="${pageContext.request.contextPath}/admin/events/add" method="post"
              enctype="multipart/form-data" onsubmit="return validateEventForm()">

            <div class="form-section-title">&#127917; Event Information</div>

            <div class="form-group">
                <label for="title">Event Title *</label>
                <input type="text" id="title" name="title" placeholder="Enter event title" required>
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <textarea id="description" name="description" placeholder="Describe the event in detail..."></textarea>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="categoryId">Category *</label>
                    <select id="categoryId" name="categoryId" required>
                        <option value="">-- Select Category --</option>
                        <c:forEach var="cat" items="${categories}">
                            <option value="${cat.categoryId}">${cat.categoryName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="location">Location *</label>
                    <input type="text" id="location" name="location" placeholder="Event venue / city" required>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="eventDate">Event Date *</label>
                    <input type="date" id="eventDate" name="eventDate" required>
                </div>
                <div class="form-group">
                    <label for="eventTime">Event Time *</label>
                    <input type="time" id="eventTime" name="eventTime" required>
                </div>
            </div>

            <div class="form-section-title" style="margin-top:8px;">&#128176; Pricing &amp; Capacity</div>

            <div class="form-row">
                <div class="form-group">
                    <label for="ticketPrice">Ticket Price (NPR) *</label>
                    <input type="number" id="ticketPrice" name="ticketPrice"
                           min="1" step="0.01" placeholder="e.g. 500" required>
                </div>
                <div class="form-group">
                    <label for="totalSeats">Total Seats *</label>
                    <input type="number" id="totalSeats" name="totalSeats"
                           min="1" placeholder="e.g. 200" required>
                </div>
            </div>

            <div class="form-section-title" style="margin-top:8px;">&#128247; Media</div>
            <div class="form-group">
                <label for="imageFile">Event Image</label>
                <input type="file" id="imageFile" name="imageFile" accept="image/*" required>
                <small class="text-muted">
                    Select an image from your computer to upload.
                </small>
            </div>

            <div style="display:flex;gap:12px;margin-top:8px;">
                <button type="submit" class="btn btn-primary">&#10003; Create Event</button>
                <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-outline">Cancel</a>
            </div>
        </form>
    </div>

    <div class="admin-panel">
        <h3 class="card-title" style="margin-bottom:8px;">Event Quality Tips</h3>
        <p class="text-muted">Use clear titles, add descriptive details, and pick categories to improve discovery.</p>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/validation.js"></script>
<%@ include file="/views/common/footer.jsp" %>
