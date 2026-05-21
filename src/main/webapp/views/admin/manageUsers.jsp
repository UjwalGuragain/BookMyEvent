<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 1:03 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/views/common/header.jsp" %>
<%@ include file="/views/common/navbar.jsp" %>

<main class="page-shell">
    <section class="page-hero full-bleed">
        <div class="page-hero-title">Manage Users</div>
        <div class="page-hero-subtitle">Review user accounts and manage access permissions.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-hero btn-hero-white">View Reports</a>
            <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-hero btn-hero-outline">Manage Events</a>
        </div>
    </section>

    <div class="admin-strip">
        <div class="admin-strip-card">
            <h4>Total Users</h4>
            <p class="text-muted">${users.size()} registered accounts</p>
        </div>
        <div class="admin-strip-card">
            <h4>Access Control</h4>
            <p class="text-muted">Block or restore access with one click.</p>
        </div>
        <div class="admin-strip-card">
            <h4>Support</h4>
            <p class="text-muted">Respond to user issues quickly.</p>
        </div>
    </div>

    <div class="page-actions">
        <h2 class="page-title" style="margin-bottom:0;">&#128101; Manage Users</h2>
        <span class="badge" style="font-size:.9rem;padding:6px 14px;">
            Total: ${users.size()} users
        </span>
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>#ID</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Status</th>
                <th>Registered On</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty users}">
                    <tr>
                        <td colspan="7" class="text-left" style="padding:40px;color:var(--text-muted);">
                            No users registered yet.
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="u" items="${users}">
                        <tr>
                            <td>${u.userId}</td>
                            <td>
                                <div style="display:flex;align-items:center;gap:10px;">
                                    <div style="width:34px;height:34px;border-radius:50%;background:linear-gradient(135deg,var(--primary),#7c3aed);
                                             display:flex;align-items:center;justify-content:center;
                                             color:#fff;font-weight:700;font-size:.85rem;flex-shrink:0;">
                                            ${fn:substring(u.fullName,0,1)}
                                    </div>
                                    <strong>${u.fullName}</strong>
                                </div>
                            </td>
                            <td class="text-muted">${u.email}</td>
                            <td>${u.phone}</td>
                            <td>
                                    <span class="status-badge ${u.status == 'ACTIVE' ? 'status-active' : 'status-blocked'}">
                                            ${u.status}
                                    </span>
                            </td>
                            <td class="text-muted" style="font-size:.82rem;">${u.createdAt}</td>
                            <td>
                                <div class="table-actions">
                                    <c:choose>
                                        <c:when test="${u.status == 'ACTIVE'}">
                                            <a href="${pageContext.request.contextPath}/admin/users/block?id=${u.userId}"
                                               class="btn btn-sm btn-danger"
                                               data-confirm="Block user ${u.fullName}?">
                                                &#128683; Block
                                            </a>
                                        </c:when>
                                        <c:otherwise>
                                            <a href="${pageContext.request.contextPath}/admin/users/unblock?id=${u.userId}"
                                               class="btn btn-sm btn-success">
                                                &#9989; Unblock
                                            </a>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</main>

<%@ include file="/views/common/footer.jsp" %>