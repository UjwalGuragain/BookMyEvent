<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 1:04 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/views/common/header.jsp" %>
<%@ include file="/views/common/navbar.jsp" %>

<main class="page-shell">

    <!-- Page Hero -->
    <section class="page-hero full-bleed">
        <div class="page-hero-title">&#127915; About BookMyEvent</div>
        <div class="page-hero-subtitle">A smart event and ticket booking system built for event-goers and organizers alike.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-white">Browse Events</a>
            <a href="${pageContext.request.contextPath}/pages/contact" class="btn btn-hero btn-hero-outline">Contact Us</a>
        </div>
    </section>

    <!-- Mission -->
    <div class="card" style="margin-bottom:28px;">
        <h2 class="card-title">Our Mission</h2>
        <p style="color:var(--text-muted);line-height:1.8;margin-top:12px;">
            BookMyEvent was created to replace the frustrating, manual process of event ticketing with a
            fast, reliable, and user-friendly online platform. Whether you are a music lover, a workshop
            enthusiast, or a corporate event planner, we bring all events to your fingertips — browse,
            book, and attend without the hassle.
        </p>
    </div>

    <!-- Values -->
    <div class="section">
        <h2 class="section-title">Our Values</h2>
        <div class="about-grid">
            <div class="about-card">
                <h3 class="card-title">Trusted Experiences</h3>
                <p class="text-muted">We highlight verified events and reliable organizers.</p>
            </div>
            <div class="about-card">
                <h3 class="card-title">Community First</h3>
                <p class="text-muted">We amplify local events and emerging creators.</p>
            </div>
            <div class="about-card">
                <h3 class="card-title">Smooth Booking</h3>
                <p class="text-muted">Fast discovery and seamless checkout from any device.</p>
            </div>
        </div>
    </div>

    <!-- Features Grid -->
    <h2 class="page-title" style="margin-bottom:20px;">What We Offer</h2>
    <div class="stats-grid" style="margin-bottom:40px;">
        <div class="stat-card">
            <div class="stat-icon">&#128197;</div>
            <div class="stat-label" style="font-size:1rem;font-weight:600;margin-top:8px;">Easy Booking</div>
            <p style="color:var(--text-muted);font-size:.85rem;margin-top:6px;">
                Book tickets for any event in seconds with real-time seat availability.
            </p>
        </div>
        <div class="stat-card accent">
            <div class="stat-icon">&#128274;</div>
            <div class="stat-label" style="font-size:1rem;font-weight:600;margin-top:8px;">Secure &amp; Reliable</div>
            <p style="color:var(--text-muted);font-size:.85rem;margin-top:6px;">
                Your data is protected with hashed passwords and role-based access control.
            </p>
        </div>
        <div class="stat-card success">
            <div class="stat-icon">&#128202;</div>
            <div class="stat-label" style="font-size:1rem;font-weight:600;margin-top:8px;">Admin Insights</div>
            <p style="color:var(--text-muted);font-size:.85rem;margin-top:6px;">
                Powerful admin panel with reports, revenue tracking, and booking management.
            </p>
        </div>
        <div class="stat-card info">
            <div class="stat-icon">&#10084;</div>
            <div class="stat-label" style="font-size:1rem;font-weight:600;margin-top:8px;">Wishlist</div>
            <p style="color:var(--text-muted);font-size:.85rem;margin-top:6px;">
                Save events you love to your personal wishlist and book when you're ready.
            </p>
        </div>
    </div>

    <!-- Team Section -->
    <h2 class="page-title" style="margin-bottom:20px;">Meet the Team</h2>
    <div class="card" style="margin-bottom:40px;">
        <p style="color:var(--text-muted);margin-bottom:20px;line-height:1.7;">
            BookMyEvent is a group project developed by <strong>Tech Architects</strong> for the
            <em>CC5054NT Advanced Programming and Technologies</em> module at
            London Metropolitan University / Itahari International College, Spring Semester 2026.
        </p>
        <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:16px;">
            <div style="background:var(--bg);border-radius:var(--radius-sm);padding:16px;text-align:center;border:1px solid var(--border);">
                <div style="font-size:2rem;">&#128100;</div>
                <div style="font-weight:600;margin-top:8px;">Ujwal Guragain</div>
                <div style="font-size:.8rem;color:var(--primary);margin-top:2px;">Group Leader &bull; 24046133</div>
            </div>
            <div style="background:var(--bg);border-radius:var(--radius-sm);padding:16px;text-align:center;border:1px solid var(--border);">
                <div style="font-size:2rem;">&#128100;</div>
                <div style="font-weight:600;margin-top:8px;">Prashna Raut</div>
                <div style="font-size:.8rem;color:var(--text-muted);margin-top:2px;">24045982</div>
            </div>
            <div style="background:var(--bg);border-radius:var(--radius-sm);padding:16px;text-align:center;border:1px solid var(--border);">
                <div style="font-size:2rem;">&#128100;</div>
                <div style="font-weight:600;margin-top:8px;">Tina Magar</div>
                <div style="font-size:.8rem;color:var(--text-muted);margin-top:2px;">24046129</div>
            </div>
            <div style="background:var(--bg);border-radius:var(--radius-sm);padding:16px;text-align:center;border:1px solid var(--border);">
                <div style="font-size:2rem;">&#128100;</div>
                <div style="font-weight:600;margin-top:8px;">Yogesh Phuyal</div>
                <div style="font-size:.8rem;color:var(--text-muted);margin-top:2px;">24046145</div>
            </div>
            <div style="background:var(--bg);border-radius:var(--radius-sm);padding:16px;text-align:center;border:1px solid var(--border);">
                <div style="font-size:2rem;">&#128100;</div>
                <div style="font-weight:600;margin-top:8px;">Aavishkar Timsina</div>
                <div style="font-size:.8rem;color:var(--text-muted);margin-top:2px;">24045779</div>
            </div>
            <div style="background:var(--bg);border-radius:var(--radius-sm);padding:16px;text-align:center;border:1px solid var(--border);">
                <div style="font-size:2rem;">&#128100;</div>
                <div style="font-weight:600;margin-top:8px;">Prasanna Raj Wosti</div>
                <div style="font-size:.8rem;color:var(--text-muted);margin-top:2px;">24045978</div>
            </div>
        </div>
    </div>

    <!-- Tech Stack -->
    <div class="card" style="margin-bottom:40px;">
        <h2 class="card-title">Technology Stack</h2>
        <div style="display:flex;flex-wrap:wrap;gap:10px;margin-top:16px;">
            <span class="badge" style="font-size:.85rem;padding:6px 14px;">Java (Jakarta EE)</span>
            <span class="badge" style="font-size:.85rem;padding:6px 14px;">JSP / Servlets</span>
            <span class="badge" style="font-size:.85rem;padding:6px 14px;">MySQL</span>
            <span class="badge" style="font-size:.85rem;padding:6px 14px;">MVC Architecture</span>
            <span class="badge" style="font-size:.85rem;padding:6px 14px;">Apache Tomcat</span>
            <span class="badge" style="font-size:.85rem;padding:6px 14px;">CSS3</span>
            <span class="badge" style="font-size:.85rem;padding:6px 14px;">Maven</span>
        </div>
    </div>

    <!-- Call to Action Panel -->
    <div class="info-panel">
        <h2 class="section-title" style="font-size:1.5rem;margin-bottom:10px;">Ready to Celebrate?</h2>
        <p class="text-muted">Discover festivals, concerts, and workshops tailored to your city.</p>
        <div style="margin-top:12px;">
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-primary">Explore Events</a>
            <a href="${pageContext.request.contextPath}/pages/contact" class="btn btn-outline" style="margin-left:8px;">Contact Us</a>
        </div>
    </div>

</main>

<%@ include file="/views/common/footer.jsp" %>
