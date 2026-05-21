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
        <div class="page-hero-title">Reports &amp; Analytics</div>
        <div class="page-hero-subtitle">Track performance, revenue, and booking trends at a glance.</div>
        <div class="page-hero-actions">
            <button onclick="window.print()" class="btn btn-hero btn-hero-white">Print Report</button>
            <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-hero btn-hero-outline">Manage Events</a>
        </div>
    </section>

    <div class="admin-strip">
        <div class="admin-strip-card">
            <h4>Report Scope</h4>
            <p class="text-muted">All-time performance snapshot</p>
        </div>
        <div class="admin-strip-card">
            <h4>Export Ready</h4>
            <p class="text-muted">Print or download for stakeholders</p>
        </div>
        <div class="admin-strip-card">
            <h4>Insights</h4>
            <p class="text-muted">Monitor revenue and booking trends</p>
        </div>
    </div>

    <div class="admin-callout">
        <div>
            <strong>Note:</strong> High-demand events are highlighted in the top list.
        </div>
        <span class="admin-tag">Analytics</span>
    </div>

    <div class="page-actions">
        <h2 class="page-title" style="margin-bottom:0;">&#128202; Reports &amp; Analytics</h2>
        <button onclick="window.print()" class="btn btn-outline">&#128438; Print Report</button>
    </div>

    <!-- Summary Stats -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon">&#127917;</div>
            <div class="stat-value">${totalEvents}</div>
            <div class="stat-label">Active Events</div>
        </div>
        <div class="stat-card accent">
            <div class="stat-icon">&#128195;</div>
            <div class="stat-value">${totalBookings}</div>
            <div class="stat-label">Confirmed Bookings</div>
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

    <!-- Average Booking Value -->
    <div class="card" style="margin-bottom:24px;">
        <div class="card-header">
            <div class="card-title">&#128200; Key Metrics</div>
        </div>
        <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:20px;">
            <div style="text-align:center;padding:20px;">
                <p class="text-muted" style="font-size:.85rem;">Avg. Booking Value</p>
                <p style="font-family:var(--font-head);font-size:1.6rem;font-weight:800;color:var(--primary);margin-top:6px;">
                    NPR
                    <c:choose>
                        <c:when test="${totalBookings > 0}">
                            <fmt:formatNumber value="${totalRevenue / totalBookings}" pattern="#,##0.00"/>
                        </c:when>
                        <c:otherwise>0.00</c:otherwise>
                    </c:choose>
                </p>
            </div>
            <div style="text-align:center;padding:20px;">
                <p class="text-muted" style="font-size:.85rem;">Bookings per Event</p>
                <p style="font-family:var(--font-head);font-size:1.6rem;font-weight:800;color:var(--accent-dark);margin-top:6px;">
                    <c:choose>
                        <c:when test="${totalEvents > 0}">
                            <fmt:formatNumber value="${totalBookings / totalEvents}" pattern="#,##0.0"/>
                        </c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </p>
            </div>
            <div style="text-align:center;padding:20px;">
                <p class="text-muted" style="font-size:.85rem;">Revenue per User</p>
                <p style="font-family:var(--font-head);font-size:1.6rem;font-weight:800;color:var(--success);margin-top:6px;">
                    NPR
                    <c:choose>
                        <c:when test="${totalUsers > 0}">
                            <fmt:formatNumber value="${totalRevenue / totalUsers}" pattern="#,##0.00"/>
                        </c:when>
                        <c:otherwise>0.00</c:otherwise>
                    </c:choose>
                </p>
            </div>
        </div>
    </div>

    <!-- Popular Events Table -->
    <div class="card">
        <div class="card-header">
            <div class="card-title">&#128293; Top 5 Popular Events</div>
        </div>
        <div class="table-container" style="box-shadow:none;border:none;">
            <table>
                <thead>
                <tr>
                    <th>Rank</th>
                    <th>Event Title</th>
                    <th style="text-align:center;">Total Bookings</th>
                    <th style="text-align:right;">Revenue (NPR)</th>
                </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${empty popularEvents}">
                        <tr>
                            <td colspan="4" class="text-left" style="padding:40px;color:var(--text-muted);">
                                No confirmed bookings yet.
                            </td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="e" items="${popularEvents}" varStatus="st">
                            <tr>
                                <td>
                                        <span style="font-family:var(--font-head);font-weight:800;
                                                color:${st.index == 0 ? '#f59e0b' : st.index == 1 ? '#94a3b8' : st.index == 2 ? '#cd7f32' : 'var(--text-muted)'};">
                                            #${st.index + 1}
                                        </span>
                                </td>
                                <td><strong>${e.title}</strong></td>
                                <td style="text-align:center;">
                                    <span class="badge badge-info">${e.bookingCount} bookings</span>
                                </td>
                                <td style="text-align:right;font-weight:700;color:var(--success);">
                                    <fmt:formatNumber value="${e.revenue}" pattern="#,##0.00"/>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</main>

<%@ include file="/views/common/footer.jsp" %>