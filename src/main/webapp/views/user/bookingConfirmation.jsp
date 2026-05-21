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
        <div class="page-hero-title">Booking Confirmation</div>
        <div class="page-hero-subtitle">Your ticket details are ready. Save or print them for entry.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/user/booking/history" class="btn btn-hero btn-hero-white">My Bookings</a>
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-outline">Browse Events</a>
        </div>
    </section>

    <c:if test="${not empty booking}">
        <div class="ticket-card">
            <!-- Ticket Header -->
            <div class="ticket-header">
                <div style="font-size:3rem;">&#127915;</div>
                <h2>Booking Confirmed!</h2>
                <p style="opacity:.8;margin-top:4px;">Your ticket has been reserved successfully.</p>
            </div>

            <!-- Booking ID Badge -->
            <div style="text-align:left;padding:20px 0 0;">
                <div class="booking-id-badge">
                    Booking #${booking.bookingId}
                </div>
            </div>

            <!-- Ticket Details -->
            <div class="ticket-body">
                <div class="ticket-row">
                    <span class="label">&#127914; Event</span>
                    <span class="value">${booking.eventTitle}</span>
                </div>
                <div class="ticket-row">
                    <span class="label">&#128197; Date</span>
                    <span class="value">${booking.eventDate}</span>
                </div>
                <div class="ticket-row">
                    <span class="label">&#128205; Location</span>
                    <span class="value">${booking.eventLocation}</span>
                </div>
                <div class="ticket-row">
                    <span class="label">&#128100; Attendee</span>
                    <span class="value">${booking.userFullName}</span>
                </div>
                <div class="ticket-row">
                    <span class="label">&#128232; Email</span>
                    <span class="value">${booking.userEmail}</span>
                </div>
                <hr class="ticket-divider">
                <div class="ticket-row">
                    <span class="label">&#127917; Tickets</span>
                    <span class="value">${booking.numberOfTickets}</span>
                </div>
                <div class="ticket-row">
                    <span class="label">&#128176; Total Paid</span>
                    <span class="value" style="color:var(--primary);font-size:1.1rem;">
                        NPR <fmt:formatNumber value="${booking.totalAmount}" pattern="#,##0.00"/>
                    </span>
                </div>
                <div class="ticket-row">
                    <span class="label">&#10003; Status</span>
                    <span class="value">
                        <span class="badge badge-success">${booking.status}</span>
                    </span>
                </div>
            </div>

            <!-- Ticket Footer -->
            <div class="ticket-footer">
                <p class="text-muted" style="font-size:.82rem;margin-bottom:16px;">
                    Please save this booking reference. Show it at the event entrance.
                </p>
                <div style="display:flex;gap:10px;justify-content:flex-start;flex-wrap:wrap;">
                    <a href="${pageContext.request.contextPath}/user/booking/history" class="btn btn-primary">
                        &#128195; My Bookings
                    </a>
                    <a href="${pageContext.request.contextPath}/events/list" class="btn btn-outline">
                        Browse More Events
                    </a>
                    <button onclick="window.print()" class="btn btn-outline">
                        &#128438; Print Ticket
                    </button>
                </div>
            </div>
        </div>
    </c:if>

    <c:if test="${empty booking}">
        <div class="empty-state" style="margin:40px 0;">
            <div style="font-size:3rem;margin-bottom:16px;">&#10060;</div>
            <h3>Booking Not Found</h3>
            <p>We couldn't find your booking details.</p>
            <div class="page-hero-actions" style="justify-content:flex-start;margin-top:18px;">
                <a href="${pageContext.request.contextPath}/user/booking/history" class="btn btn-primary">My Bookings</a>
            </div>
        </div>
    </c:if>

    <div class="section">
        <h2 class="section-title">Next Steps</h2>
        <div class="helper-grid">
            <div class="helper-card">
                <div class="highlight-title">Save Your Ticket</div>
                <p class="text-muted">Download or print now to avoid last-minute stress.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Arrive Early</div>
                <p class="text-muted">Entry lines move faster before start time.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Invite Friends</div>
                <p class="text-muted">Share the event link and celebrate together.</p>
            </div>
        </div>
    </div>

    <div class="info-panel">
        <h3 class="section-title" style="font-size:1.3rem;margin-bottom:10px;">Entry Checklist</h3>
        <p class="text-muted">Keep these essentials handy on event day.</p>
        <div class="ticket-tips">
            <span class="ticket-tip">Carry photo ID</span>
            <span class="ticket-tip">Save a digital ticket</span>
            <span class="ticket-tip">Arrive early for entry</span>
        </div>
    </div>
</main>

<%@ include file="/views/common/footer.jsp" %>
