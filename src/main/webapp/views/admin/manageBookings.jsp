<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 1:04 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="/views/common/header.jsp" %>
<%@ include file="/views/common/navbar.jsp" %>

<main class="page-shell">
    <section class="page-hero full-bleed">
        <div class="page-hero-title">All Bookings</div>
        <div class="page-hero-subtitle">Review and monitor all ticket bookings in one place.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-hero btn-hero-white">View Reports</a>
            <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-hero btn-hero-outline">Manage Events</a>
        </div>
    </section>

    <div class="admin-strip">
        <div class="admin-strip-card">
            <h4>Total Bookings</h4>
            <p class="text-muted">${bookings.size()} recorded bookings</p>
        </div>
        <div class="admin-strip-card">
            <h4>Status Monitoring</h4>
            <p class="text-muted">Confirmed, pending, and cancelled</p>
        </div>
        <div class="admin-strip-card">
            <h4>Revenue Check</h4>
            <p class="text-muted">Track payment totals quickly</p>
        </div>
    </div>

    <div class="page-actions">
        <h2 class="page-title" style="margin-bottom:0;">&#128195; All Bookings</h2>
        <span class="badge" style="font-size:.9rem;padding:6px 14px;">
            Total: ${bookings.size()} bookings
        </span>
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>#ID</th>
                <th>User</th>
                <th>Email</th>
                <th>Event</th>
                <th>Date</th>
                <th>Tickets</th>
                <th>Amount (NPR)</th>
                <th>Status</th>
                <th>Booked On</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty bookings}">
                    <tr>
                        <td colspan="9" class="text-left" style="padding:40px;color:var(--text-muted);">
                            No bookings found.
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="b" items="${bookings}">
                        <tr>
                            <td><span class="badge">#${b.bookingId}</span></td>
                            <td><strong>${b.userFullName}</strong></td>
                            <td class="text-muted" style="font-size:.83rem;">${b.userEmail}</td>
                            <td>${b.eventTitle}</td>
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
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</main>

<%@ include file="/views/common/footer.jsp" %>