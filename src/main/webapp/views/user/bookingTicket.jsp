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
        <div class="page-hero-title">Book Tickets</div>
        <div class="page-hero-subtitle">Reserve your seats and continue to payment.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-white">Browse Events</a>
            <a href="${pageContext.request.contextPath}/user/booking/history" class="btn btn-hero btn-hero-outline">My Bookings</a>
        </div>
    </section>

    <div class="stats-strip">
        <div class="stats-strip-card">
            <h4>Fast Checkout</h4>
            <p class="text-muted">Secure payments in under a minute.</p>
        </div>
        <div class="stats-strip-card">
            <h4>Guaranteed Seats</h4>
            <p class="text-muted">Reserve instantly before they sell out.</p>
        </div>
        <div class="stats-strip-card">
            <h4>Instant Ticket</h4>
            <p class="text-muted">Ticket arrives right after payment.</p>
        </div>
    </div>

    <div class="payment-card">
        <h2 class="page-title" style="margin-bottom:6px;">&#127914; Book Tickets</h2>
        <p class="text-muted" style="margin-bottom:24px;">Fill in the details below to reserve your spot.</p>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <c:if test="${not empty event}">
            <!-- Event Summary -->
            <div class="section-card" style="background:var(--primary-light);margin-bottom:24px;">
                <span class="badge">${event.categoryName}</span>
                <h3 style="font-family:var(--font-head);font-size:1.15rem;margin:8px 0 6px;">${event.title}</h3>
                <p class="event-meta">&#128197; ${event.eventDate} &nbsp;&#128336; ${event.eventTime}</p>
                <p class="event-meta">&#128205; ${event.location}</p>
                <p class="event-meta" style="margin-top:6px;">
                    <strong>Available Seats:</strong>
                    <span class="${event.availableSeats == 0 ? 'sold-out' : 'seats-available'}">${event.availableSeats}</span>
                </p>
                <p class="event-price" style="margin-top:8px;">
                    NPR <fmt:formatNumber value="${event.ticketPrice}" pattern="#,##0.00"/> / ticket
                </p>
            </div>

            <c:choose>
                <c:when test="${event.availableSeats > 0}">
                    <form action="${pageContext.request.contextPath}/user/booking/book" method="post"
                          onsubmit="return validateBookingForm()">
                        <input type="hidden" name="eventId" value="${event.eventId}">
                        <input type="hidden" id="pricePerTicket" value="${event.ticketPrice}">

                        <div class="form-group">
                            <label for="numberOfTickets">Number of Tickets</label>
                            <input type="number" id="numberOfTickets" name="numberOfTickets"
                                   min="1" max="${event.availableSeats}" value="1" required>
                        </div>

                        <div class="section-card" style="background:var(--bg);margin-bottom:20px;">
                            <div class="flex-between">
                                <span class="text-muted">Total Amount:</span>
                                <span id="totalAmount" style="font-family:var(--font-head);font-size:1.2rem;font-weight:800;color:var(--primary);">
                                    NPR <fmt:formatNumber value="${event.ticketPrice}" pattern="#,##0.00"/>
                                </span>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary btn-full">
                            &#10003; Proceed to Payment
                        </button>
                        <a href="${pageContext.request.contextPath}/events/detail?id=${event.eventId}"
                           class="btn btn-outline btn-full" style="margin-top:10px;">&#8592; Back to Event</a>
                    </form>
                </c:when>
                <c:otherwise>
                    <div class="alert alert-error">Sorry, this event is sold out.</div>
                    <a href="${pageContext.request.contextPath}/events/list" class="btn btn-outline btn-full">Browse Other Events</a>
                </c:otherwise>
            </c:choose>
        </c:if>
    </div>

    <div class="section">
        <h2 class="section-title">Before You Book</h2>
        <div class="helper-grid">
            <div class="helper-card">
                <div class="highlight-title">Check Seat Availability</div>
                <p class="text-muted">Seats update in real-time.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Payment Options</div>
                <p class="text-muted">Choose eSewa, Khalti, card, or cash.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Ticket Delivery</div>
                <p class="text-muted">Ticket is available immediately after payment.</p>
            </div>
        </div>
    </div>

    <div class="info-panel">
        <h3 class="section-title" style="font-size:1.3rem;margin-bottom:10px;">Before Checkout</h3>
        <p class="text-muted">Review attendee details and ticket quantity before continuing.</p>
        <div class="ticket-tips">
            <span class="ticket-tip">Check seat availability</span>
            <span class="ticket-tip">Verify event date & time</span>
            <span class="ticket-tip">Keep your email active</span>
        </div>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/validation.js"></script>
<%@ include file="/views/common/footer.jsp" %>
