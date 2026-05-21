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
        <div class="page-hero-title">Admin Dashboard</div>
        <div class="page-hero-subtitle">Monitor bookings, revenue, and event performance in real time.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/admin/events/add" class="btn btn-hero btn-hero-white">Add Event</a>
            <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-hero btn-hero-outline">View Reports</a>
        </div>
    </section>

    <!-- Welcome Banner -->
    <div class="dashboard-welcome">
        <h1>Welcome back, ${sessionScope.loggedInUser.fullName}!</h1>
        <p>Here's what's happening with BookMyEvent today.</p>
    </div>

    <!-- System Health Strip -->
    <div class="admin-strip">
        <div class="admin-strip-card">
            <h4>System Health</h4>
            <p class="text-muted">All services operational</p>
        </div>
        <div class="admin-strip-card">
            <h4>Revenue Snapshot</h4>
            <p class="text-muted">Updated in real time</p>
        </div>
        <div class="admin-strip-card">
            <h4>Tasks</h4>
            <p class="text-muted">Review pending events & reports</p>
        </div>
    </div>

    <!-- Quick Review Callout -->
    <div class="admin-callout">
        <div>
            <strong>Quick Review:</strong> Check booking spikes and event capacity for this weekend.
        </div>
        <span class="admin-tag">Priority</span>
    </div>

    <!-- Stats Grid -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon">&#127917;</div>
            <div class="stat-value">${totalEvents}</div>
            <div class="stat-label">Active Events</div>
        </div>
        <div class="stat-card accent">
            <div class="stat-icon">&#128195;</div>
            <div class="stat-value">${totalBookings}</div>
            <div class="stat-label">Total Bookings</div>
        </div>
        <div class="stat-card success">
            <div class="stat-icon">&#128176;</div>
            <div class="stat-value">
                NPR <fmt:formatNumber value="${totalRevenue}" pattern="#,##0"/>
            </div>
            <div class="stat-label">Total Revenue</div>
        </div>
        <div class="stat-card info">
            <div class="stat-icon">&#128100;</div>
            <div class="stat-value">${totalUsers}</div>
            <div class="stat-label">Registered Users</div>
        </div>
    </div>

    <!-- Quick Actions -->
    <h3 class="card-title" style="margin-bottom:16px;">Quick Actions</h3>
    <div class="quick-actions">
        <a href="${pageContext.request.contextPath}/admin/events/add" class="quick-action-card">
            <div class="qa-icon">&#43;&#127917;</div>
            <div class="qa-label">Add Event</div>
        </a>
        <a href="${pageContext.request.contextPath}/admin/events" class="quick-action-card">
            <div class="qa-icon">&#128196;</div>
            <div class="qa-label">Manage Events</div>
        </a>
        <a href="${pageContext.request.contextPath}/admin/bookings" class="quick-action-card">
            <div class="qa-icon">&#128195;</div>
            <div class="qa-label">View Bookings</div>
        </a>
        <a href="${pageContext.request.contextPath}/admin/users" class="quick-action-card">
            <div class="qa-icon">&#128101;</div>
            <div class="qa-label">Manage Users</div>
        </a>
        <a href="${pageContext.request.contextPath}/admin/reports" class="quick-action-card">
            <div class="qa-icon">&#128202;</div>
            <div class="qa-label">Reports</div>
        </a>
    </div>

    <!-- Popular Events -->
    <c:if test="${not empty popularEvents}">
        <div class="card" style="margin-top:8px;">
            <div class="card-header">
                <div class="card-title">&#128293; Popular Events</div>
                <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-sm btn-outline">Full Report</a>
            </div>
            <div class="table-container" style="box-shadow:none;border:none;">
                <table class="popular-events-table">
                    <thead>
                    <tr>
                        <th>Rank</th>
                        <th>Event Title</th>
                        <th>Bookings</th>
                        <th>Revenue (NPR)</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="e" items="${popularEvents}" varStatus="st">
                        <tr>
                            <td><strong>#${st.index + 1}</strong></td>
                            <td>${e.title}</td>
                            <td>${e.bookingCount}</td>
                            <td><fmt:formatNumber value="${e.revenue}" pattern="#,##0.00"/></td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </c:if>

</main>

<%@ include file="/views/common/footer.jsp" %>
