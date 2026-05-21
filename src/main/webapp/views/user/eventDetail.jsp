<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 1:00 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="/views/common/header.jsp" %>
<%@ include file="/views/common/navbar.jsp" %>

<main class="page-shell">
    <section class="page-hero full-bleed">
        <div class="page-hero-title">${event.title}</div>
        <div class="page-hero-subtitle">${event.categoryName} &bull; ${event.location}</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-white">All Events</a>
            <a href="${pageContext.request.contextPath}/pages/contact" class="btn btn-hero btn-hero-outline">Need Help?</a>
        </div>
    </section>

    <div class="event-detail">
        <c:if test="${not empty event.imagePath}">
            <img src="${pageContext.request.contextPath}/assets/images/events/${event.imagePath}" alt="${event.title}" class="event-detail-img">
        </c:if>

        <div class="event-detail-info">
            <span class="badge">${event.categoryName}</span>
            <h1>${event.title}</h1>
            <div class="detail-meta">
                <p class="event-meta">&#128197; <strong>Date:</strong> ${event.eventDate}</p>
                <p class="event-meta">&#128336; <strong>Time:</strong> ${event.eventTime}</p>
                <p class="event-meta">&#128205; <strong>Location:</strong> ${event.location}</p>
                <p class="event-meta">&#127915; <strong>Available Seats:</strong>
                    <span class="${event.availableSeats == 0 ? 'sold-out' : 'seats-available'}">${event.availableSeats}</span>
                </p>
            </div>
            <p class="event-price">Price: NPR <fmt:formatNumber value="${event.ticketPrice}" pattern="#,##0.00"/> / ticket</p>

            <div class="event-description">
                <h3>About this Event</h3>
                <p>${event.description}</p>
                <div class="event-pro-tips" style="margin-top: 24px; padding: 16px; background: var(--bg); border-radius: var(--radius-sm); border-left: 4px solid var(--accent);">
                    <h4 style="margin-bottom: 8px; color: var(--primary);">Pro Tips for Attendees</h4>
                    <ul style="padding-left: 20px; color: var(--text-muted); font-size: 0.95rem; line-height: 1.6;">
                        <li>Arrive at least 30 minutes early to secure parking and find your seats.</li>
                        <li>Have your digital ticket (from your Booking History) ready on your phone.</li>
                        <li>Check the venue guidelines for any prohibited items before you leave.</li>
                    </ul>
                </div>
            </div>

            <div class="event-actions">
                <c:if test="${not empty sessionScope.loggedInUser && sessionScope.role == 'USER'}">
                    <c:choose>
                        <c:when test="${event.availableSeats > 0}">
                            <a href="${pageContext.request.contextPath}/user/booking/book?eventId=${event.eventId}" class="btn btn-primary">Book Tickets</a>
                        </c:when>
                        <c:otherwise>
                            <button class="btn btn-disabled" disabled>Sold Out</button>
                        </c:otherwise>
                    </c:choose>
                    <form action="${pageContext.request.contextPath}/user/wishlist/toggle" method="post" style="display:inline;">
                        <input type="hidden" name="eventId" value="${event.eventId}">
                        <input type="hidden" name="action" value="add">
                        <button type="submit" class="btn btn-outline">&#9825; Add to Wishlist</button>
                    </form>
                </c:if>
                <c:if test="${empty sessionScope.loggedInUser}">
                    <a href="${pageContext.request.contextPath}/auth/login" class="btn btn-primary">Login to Book</a>
                </c:if>
            </div>
        </div>
    </div>

    <div class="section">
        <h2 class="section-title">Event Highlights</h2>
        <div class="highlight-grid">
            <div class="highlight-card">
                <div class="highlight-title">What to Expect</div>
                <p class="text-muted">Live performances, curated ambience, and a vibrant crowd.</p>
            </div>
            <div class="highlight-card">
                <div class="highlight-title">Best Arrival Time</div>
                <p class="text-muted">Arrive 30 minutes early for smooth entry and seating.</p>
            </div>
            <div class="highlight-card">
                <div class="highlight-title">Dress Code</div>
                <p class="text-muted">Festive casual. Comfort is key for dancing and movement.</p>
            </div>
        </div>
    </div>

    <div class="info-panel">
        <h3 class="section-title" style="font-size:1.4rem;margin-bottom:10px;">Booking Policy</h3>
        <p class="text-muted">Tickets are subject to availability. Refunds depend on event organizer policy.</p>
        <div class="ticket-tips">
            <span class="ticket-tip">Valid ID required</span>
            <span class="ticket-tip">Screenshots not accepted</span>
            <span class="ticket-tip">Gates close 15 mins after start</span>
        </div>
    </div>

    <div class="info-panel">
        <h3 class="section-title" style="font-size:1.4rem;margin-bottom:10px;">Venue Notes</h3>
        <p class="text-muted">Entry requirements and onsite services may vary by organizer.</p>
        <div class="ticket-tips">
            <span class="ticket-tip">Carry a valid photo ID</span>
            <span class="ticket-tip">Outside food restrictions apply</span>
            <span class="ticket-tip">Arrive 20 minutes early</span>
        </div>
    </div>
</main>

<%@ include file="/views/common/footer.jsp" %>
