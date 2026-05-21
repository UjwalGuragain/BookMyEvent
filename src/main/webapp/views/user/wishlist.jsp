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
        <div class="page-hero-title">My Wishlist</div>
        <div class="page-hero-subtitle">Save events you love and book them when you're ready.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-white">Browse Events</a>
            <a href="${pageContext.request.contextPath}/user/booking/history" class="btn btn-hero btn-hero-outline">My Bookings</a>
        </div>
    </section>

    <div class="stats-strip">
        <div class="stats-strip-card">
            <h4>Saved Events</h4>
            <p class="text-muted">Keep track of experiences you love.</p>
        </div>
        <div class="stats-strip-card">
            <h4>Next Step</h4>
            <p class="text-muted">Book before tickets sell out.</p>
        </div>
        <div class="stats-strip-card">
            <h4>Smart Alerts</h4>
            <p class="text-muted">We notify you about price drops.</p>
        </div>
    </div>

    <c:choose>
        <c:when test="${empty wishlistItems}">
            <div class="empty-state">
                <div style="font-size:3rem;margin-bottom:16px;">&#9825;</div>
                <h3>Your wishlist is empty</h3>
                <p>Save events you're interested in and book them later!</p>
                <div class="page-hero-actions" style="justify-content:flex-start;margin-top:18px;">
                    <a href="${pageContext.request.contextPath}/events/list" class="btn btn-primary">Explore Events</a>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <p class="text-muted" style="margin-bottom:20px;">
                You have <strong>${wishlistItems.size()}</strong> event(s) saved.
            </p>
            <div class="wishlist-grid">
                <c:forEach var="item" items="${wishlistItems}">
                    <div class="wishlist-card">
                        <div>
                            <h3 style="font-family:var(--font-head);font-size:1rem;font-weight:700;margin-bottom:6px;">
                                    ${item.eventTitle}
                            </h3>
                            <p class="event-meta">&#128197; ${item.eventDate}</p>
                            <p class="event-meta">&#128205; ${item.eventLocation}</p>
                            <p class="event-price" style="margin-top:8px;">
                                NPR <fmt:formatNumber value="${item.ticketPrice}" pattern="#,##0.00"/>
                            </p>
                        </div>
                        <div style="display:flex;gap:8px;margin-top:8px;">
                            <a href="${pageContext.request.contextPath}/events/detail?id=${item.eventId}"
                               class="btn btn-primary btn-sm">View Event</a>
                            <form action="${pageContext.request.contextPath}/user/wishlist/toggle" method="post">
                                <input type="hidden" name="eventId" value="${item.eventId}">
                                <input type="hidden" name="action" value="remove">
                                <button type="submit" class="btn btn-danger btn-sm"
                                        onclick="return confirm('Remove from wishlist?')">
                                    &#128465;
                                </button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

    <div class="info-panel">
        <h3 class="section-title" style="font-size:1.3rem;margin-bottom:10px;">Wishlist Tips</h3>
        <p class="text-muted">Add events early and book before seats sell out.</p>
        <div class="ticket-tips">
            <span class="ticket-tip">Save events for later</span>
            <span class="ticket-tip">Compare prices across dates</span>
            <span class="ticket-tip">Set reminders for drops</span>
        </div>
    </div>

    <div class="section">
        <h2 class="section-title">Recommended For You</h2>
        <div class="recommend-grid">
            <div class="recommend-card">
                <div class="highlight-title">Weekend Festival Pass</div>
                <p class="text-muted">Bundle pass with VIP lounge access.</p>
            </div>
            <div class="recommend-card">
                <div class="highlight-title">Workshop Series</div>
                <p class="text-muted">Back-to-back sessions with mentors.</p>
            </div>
            <div class="recommend-card">
                <div class="highlight-title">City Lights Concert</div>
                <p class="text-muted">Limited seats in the front rows.</p>
            </div>
        </div>
    </div>
</main>

<%@ include file="/views/common/footer.jsp" %>
