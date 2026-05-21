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
    <div class="page-hero-title">Upcoming Events</div>
    <div class="page-hero-subtitle">Browse the latest events and filter by category, date, or keyword.</div>
    <div class="page-hero-actions">
      <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-white">All Events</a>
      <a href="${pageContext.request.contextPath}/pages/about" class="btn btn-hero btn-hero-outline">Learn More</a>
    </div>
  </section>

  <div class="page-intro">
    <div>
      <h2 class="section-title">Find Your Next Experience</h2>
      <p class="section-subtitle">Festival nights, workshops, and community celebrations — curated for you. Use the filters below to find exactly what you're looking for, or browse our trending events to get inspired for your next weekend out.</p>
    </div>
    <span class="banner-ribbon">Trending This Week</span>
  </div>

  <div class="meta-chips">
    <span class="chip">&#127881; Festival Season</span>
    <span class="chip">&#127926; Live Music</span>
    <span class="chip">&#128214; Workshops</span>
    <span class="chip">&#127915; Family Friendly</span>
  </div>

  <!-- Search & Filter -->
  <form class="search-bar" action="${pageContext.request.contextPath}/events/list" method="get">
    <input type="text" name="keyword" placeholder="Search events..." value="${param.keyword}">
    <select name="category">
      <option value="">All Categories</option>
      <c:forEach var="cat" items="${categories}">
        <option value="${cat.categoryId}" ${param.category == cat.categoryId ? 'selected' : ''}>${cat.categoryName}</option>
      </c:forEach>
    </select>
    <input type="date" name="date" value="${param.date}">
    <button type="submit" class="btn btn-primary">Search</button>
    <a href="${pageContext.request.contextPath}/events/list" class="btn btn-outline">Clear</a>
  </form>

  <div class="list-banner">
    <div>
      <strong>Quick tip:</strong> Use date + category filters to find events near you faster.
    </div>
    <a href="${pageContext.request.contextPath}/user/wishlist/list" class="btn btn-outline btn-sm">
      &#9825; View Wishlist
    </a>
  </div>

  <!-- Event Cards -->
  <div class="events-grid">
    <c:choose>
      <c:when test="${empty events}">
        <div class="no-results">
          <p>No events found. Try a different search.</p>
        </div>
      </c:when>
      <c:otherwise>
        <c:forEach var="event" items="${events}">
          <div class="event-card">
            <c:if test="${not empty event.imagePath}">
              <img src="${pageContext.request.contextPath}/assets/images/events/${event.imagePath}" alt="${event.title}" class="event-img">
            </c:if>
            <div class="event-card-body">
              <span class="badge">${event.categoryName}</span>
              <h3>${event.title}</h3>
              <p class="event-meta">&#128197; ${event.eventDate} &nbsp; &#128336; ${event.eventTime}</p>
              <p class="event-meta">&#128205; ${event.location}</p>
              <p class="event-price">NPR <fmt:formatNumber value="${event.ticketPrice}" pattern="#,##0.00"/></p>
              <p class="event-seats ${event.availableSeats == 0 ? 'sold-out' : ''}">
                <c:choose>
                  <c:when test="${event.availableSeats == 0}">Sold Out</c:when>
                  <c:otherwise>${event.availableSeats} seats left</c:otherwise>
                </c:choose>
              </p>
              <a href="${pageContext.request.contextPath}/events/detail?id=${event.eventId}" class="btn btn-primary btn-sm">View Details</a>
            </div>
          </div>
        </c:forEach>
      </c:otherwise>
    </c:choose>
  </div>

  <div class="section">
    <h2 class="section-title">Need Help Choosing?</h2>
    <div class="helper-grid">
      <div class="helper-card">
        <div class="highlight-title">Top Rated</div>
        <p class="text-muted">Popular events loved by the community this month.</p>
      </div>
      <div class="helper-card">
        <div class="highlight-title">Budget Picks</div>
        <p class="text-muted">Great experiences under NPR 1000.</p>
      </div>
      <div class="helper-card">
        <div class="highlight-title">VIP Moments</div>
        <p class="text-muted">Premium seating and limited-access experiences.</p>
      </div>
    </div>
  </div>

  <div class="section">
    <h2 class="section-title">Planning Checklist</h2>
    <p class="section-subtitle">Prepare your visit with these quick reminders.</p>
    <div class="ticket-tips">
      <span class="ticket-tip">Check venue location and parking</span>
      <span class="ticket-tip">Confirm start time and entry rules</span>
      <span class="ticket-tip">Save your booking ID</span>
    </div>
  </div>
</main>

<%@ include file="/views/common/footer.jsp" %>
