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
        <div class="page-hero-title">My Bookings</div>
        <div class="page-hero-subtitle">Track upcoming events, print tickets, or cancel bookings.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-white">Book New Event</a>
            <a href="${pageContext.request.contextPath}/user/profile" class="btn btn-hero btn-hero-outline">Profile</a>
        </div>
    </section>

    <div class="stats-strip">
        <div class="stats-strip-card">
            <h4>Total Bookings</h4>
            <p class="text-muted">${bookings.size()} confirmed/active records</p>
        </div>
        <div class="stats-strip-card">
            <h4>Next Step</h4>
            <p class="text-muted">View ticket details or cancel before the deadline.</p>
        </div>
        <div class="stats-strip-card">
            <h4>Support</h4>
            <p class="text-muted">Need help? Contact our team anytime.</p>
        </div>
    </div>

    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success">${sessionScope.success}</div>
        <c:remove var="success" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-error">${sessionScope.error}</div>
        <c:remove var="error" scope="session"/>
    </c:if>

    <c:choose>
        <c:when test="${empty bookings}">
            <div class="empty-state">
                <div style="font-size:3rem;margin-bottom:12px;">&#128196;</div>
                <h3>No bookings yet</h3>
                <p>You haven't booked any events. Start exploring!</p>
                <div class="page-hero-actions" style="justify-content:flex-start;margin-top:18px;">
                    <a href="${pageContext.request.contextPath}/events/list" class="btn btn-primary">Browse Events</a>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th>#ID</th>
                        <th>Event</th>
                        <th>Location</th>
                        <th>Date</th>
                        <th>Tickets</th>
                        <th>Total (NPR)</th>
                        <th>Status</th>
                        <th>Booked On</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="b" items="${bookings}">
                        <tr>
                            <td><span class="badge">#${b.bookingId}</span></td>
                            <td><strong>${b.eventTitle}</strong></td>
                            <td>&#128205; ${b.eventLocation}</td>
                            <td>&#128197; ${b.eventDate}</td>
                            <td style="text-align:center;">${b.numberOfTickets}</td>
                            <td><strong><fmt:formatNumber value="${b.totalAmount}" pattern="#,##0.00"/></strong></td>
                            <td>
                                    <span class="status-badge
                                        ${b.status == 'CONFIRMED' ? 'status-confirmed' :
                                          b.status == 'CANCELLED' ? 'status-cancelled' : 'status-pending'}">
                                            ${b.status}
                                    </span>
                            </td>
                            <td class="text-muted" style="font-size:.82rem;">${b.bookingDate}</td>
                            <td>
                                <div class="table-actions">
                                    <c:if test="${b.status == 'CONFIRMED'}">
                                        <a href="${pageContext.request.contextPath}/user/booking/confirm?bookingId=${b.bookingId}"
                                           class="btn btn-sm btn-outline">&#127914; View</a>
                                    </c:if>
                                    <c:if test="${b.status != 'CANCELLED'}">
                                        <form action="${pageContext.request.contextPath}/user/booking/cancel"
                                              method="post" style="display:inline;"
                                              onsubmit="return confirm('Cancel this booking?');">
                                            <input type="hidden" name="bookingId" value="${b.bookingId}">
                                            <button type="submit" class="btn btn-sm btn-danger">Cancel</button>
                                        </form>
                                    </c:if>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>

    <div class="info-panel">
        <h3 class="section-title" style="font-size:1.3rem;margin-bottom:10px;">Helpful Reminders</h3>
        <p class="text-muted">Tickets are sent instantly. If you cancel, refunds follow organizer policies.</p>
        <div class="ticket-tips">
            <span class="ticket-tip">Download tickets in advance</span>
            <span class="ticket-tip">Arrive 30 mins early</span>
            <span class="ticket-tip">Keep booking ID handy</span>
        </div>
    </div>
    <div class="info-panel">
        <h3 class="section-title" style="font-size:1.3rem;margin-bottom:10px;">Need to Change a Booking?</h3>
        <p class="text-muted">Cancellations depend on organizer policy. Contact support if a refund window has passed.</p>
        <div class="ticket-tips">
            <span class="ticket-tip">Cancel before the cutoff time</span>
            <span class="ticket-tip">Tickets are non-transferable</span>
            <span class="ticket-tip">Keep confirmation email safe</span>
        </div>
    </div>
</main>

<%@ include file="/views/common/footer.jsp" %>
