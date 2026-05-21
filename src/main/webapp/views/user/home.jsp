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

<section class="hero full-bleed">
    <h1>&#127915; Discover &amp; Book Events</h1>
    <p>Find concerts, workshops, festivals, and more — all in one place. Book your tickets in seconds.</p>
    <div class="hero-actions">
        <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-white">Browse Events</a>
        <c:if test="${empty sessionScope.loggedInUser}">
            <a href="${pageContext.request.contextPath}/auth/register" class="btn btn-hero btn-hero-outline">Get Started Free</a>
        </c:if>
    </div>
    <div class="hero-badges">
        <span class="hero-badge">Live Events</span>
        <span class="hero-badge">Instant Booking</span>
        <span class="hero-badge">Secure Payments</span>
        <span class="hero-badge">Curated Experiences</span>
    </div>
</section>

<main class="page-shell">
    <div class="section">
        <h2 class="section-title">Why BookMyEvent</h2>
        <p class="section-subtitle">Your festival-ready ticketing companion, designed for speed and delight.</p>
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">&#128197;</div>
                <div class="stat-label">Smart Scheduling</div>
                <div class="text-muted">Browse thousands of events by date, category, and location in seconds. Our smart scheduling algorithms ensure you never miss out on what's happening near you.</div>
            </div>
            <div class="stat-card accent">
                <div class="stat-icon">&#127915;</div>
                <div class="stat-label">Curated Lineups</div>
                <div class="text-muted">Discover trending concerts, exclusive festivals, and community events tailored to your unique preferences and past bookings.</div>
            </div>
            <div class="stat-card success">
                <div class="stat-icon">&#128274;</div>
                <div class="stat-label">Secure Checkout</div>
                <div class="text-muted">Enjoy peace of mind with our bank-grade encrypted payments and instantly verified digital booking confirmations sent straight to your inbox.</div>
            </div>
            <div class="stat-card info">
                <div class="stat-icon">&#10084;</div>
                <div class="stat-label">Wishlist Ready</div>
                <div class="text-muted">Not ready to commit? Save events you love to your personal wishlist and book them instantly when you're ready to secure your spot.</div>
            </div>
        </div>
    </div>

    <div class="section">
        <h2 class="section-title">Festive Collections</h2>
        <p class="section-subtitle">Explore celebrations curated for every vibe and city.</p>
        <div class="collection-grid">
            <div class="collection-card">
                <div class="collection-icon">&#127926;</div>
                <h3>Live Music Nights</h3>
                <p>Experience the thrill of indie stages, open-air concerts, and massive headline tours from global artists. Feel the energy of live music.</p>
                <span class="badge">Limited Seats</span>
            </div>
            <div class="collection-card">
                <div class="collection-icon">&#127881;</div>
                <h3>Festival Weekends</h3>
                <p>Immerse yourself in multi-day celebrations filled with incredible food, interactive art installations, and unforgettable VIP experiences.</p>
                <span class="badge badge-info">VIP Access</span>
            </div>
            <div class="collection-card">
                <div class="collection-icon">&#127917;</div>
                <h3>Workshops &amp; Talks</h3>
                <p>Expand your horizons with skill-focused sessions and inspiring talks hosted by leading creators, industry experts, and thought leaders.</p>
                <span class="badge badge-success">New</span>
            </div>
        </div>
    </div>

    <div class="section">
        <h2 class="section-title">City Spotlights</h2>
        <p class="section-subtitle">Handpicked experiences trending across Nepal this week.</p>
        <div class="helper-grid">
            <div class="helper-card">
                <div class="highlight-title">Kathmandu Nights</div>
                <p class="text-muted">Live music, art walks, and curated pop-up stages.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Pokhara Escapes</div>
                <p class="text-muted">Lakefront shows and open-air gatherings for weekends.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Biratnagar Picks</div>
                <p class="text-muted">Community festivals and family-friendly weekends.</p>
            </div>
        </div>
    </div>

    <c:if test="${not empty events}">
        <h2 class="section-title">Upcoming Events</h2>
        <div class="events-grid">
            <c:forEach var="event" items="${events}" end="5">
                <div class="event-card">
                    <c:choose>
                        <c:when test="${not empty event.imagePath}">
                            <img src="${pageContext.request.contextPath}/assets/images/events/${event.imagePath}"
                                 alt="${event.title}" class="event-img">
                        </c:when>
                        <c:otherwise>
                            <div class="event-img-placeholder">&#127915;</div>
                        </c:otherwise>
                    </c:choose>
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
                        <a href="${pageContext.request.contextPath}/events/detail?id=${event.eventId}"
                           class="btn btn-primary btn-sm">View Details</a>
                    </div>
                </div>
            </c:forEach>
        </div>
        <div class="text-left" style="margin-top:32px;">
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-outline">View All Events</a>
        </div>
    </c:if>

    <div class="section">
        <h2 class="section-title">How It Works</h2>
        <div class="steps-grid">
            <div class="step-card">
                <div class="step-icon">&#128269;</div>
                <h4>Discover</h4>
                <p>Find events by category, city, and date. Browse our curated catalogs and discover hidden gems in your local area with just a few clicks.</p>
            </div>
            <div class="step-card">
                <div class="step-icon">&#128179;</div>
                <h4>Book</h4>
                <p>Choose seats, secure your pass, and checkout in seconds.</p>
            </div>
            <div class="step-card">
                <div class="step-icon">&#127881;</div>
                <h4>Celebrate</h4>
                <p>Get your ticket instantly and enjoy the experience.</p>
            </div>
        </div>
    </div>

    <div class="section">
        <h2 class="section-title">What Guests Say</h2>
        <div class="testimonial-grid">
            <div class="testimonial-card">
                <p>“Super smooth booking. The festival bundle was a steal!”</p>
                <span class="text-muted">— Riya, Kathmandu</span>
            </div>
            <div class="testimonial-card">
                <p>“Loved the curated recommendations. Found amazing workshops.”</p>
                <span class="text-muted">— Arjun, Pokhara</span>
            </div>
            <div class="testimonial-card">
                <p>“Checkout is fast and secure. Great experience every time.”</p>
                <span class="text-muted">— Sita, Lalitpur</span>
            </div>
        </div>
    </div>
</main>

<%@ include file="/views/common/footer.jsp" %>
