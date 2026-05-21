<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="/views/common/header.jsp" %>
<%@ include file="/views/common/navbar.jsp" %>

<main class="page-shell">
    <section class="page-hero full-bleed">
        <div class="page-hero-title">Contact Messages</div>
        <div class="page-hero-subtitle">Review incoming messages and feedback from users.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-hero btn-hero-white">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-hero btn-hero-outline">Manage Users</a>
        </div>
    </section>

    <div class="admin-strip">
        <div class="admin-strip-card">
            <h4>Total Messages</h4>
            <p class="text-muted">${messages.size()} messages received</p>
        </div>
        <div class="admin-strip-card">
            <h4>Support Hub</h4>
            <p class="text-muted">Stay connected with your audience.</p>
        </div>
        <div class="admin-strip-card">
            <h4>Status Updates</h4>
            <p class="text-muted">Mark messages as read once resolved.</p>
        </div>
    </div>

    <div class="page-actions">
        <h2 class="page-title" style="margin-bottom:0;">&#128231; Inbox</h2>
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>Date</th>
                <th>Sender</th>
                <th>Email</th>
                <th>Subject</th>
                <th>Message</th>
                <th>Status</th>
                <th class="table-actions">Action</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty messages}">
                    <tr>
                        <td colspan="7" class="text-center" style="padding: 40px; color: var(--text-muted);">
                            &#128230; No messages in the inbox.
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="msg" items="${messages}">
                        <tr>
                            <td><fmt:formatDate value="${msg.createdAt}" pattern="yyyy-MM-dd HH:mm"/></td>
                            <td style="font-weight: 600;">${msg.name}</td>
                            <td><a href="mailto:${msg.email}">${msg.email}</a></td>
                            <td style="font-weight: 600;">${msg.subject}</td>
                            <td style="max-width: 300px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;" title="${msg.message}">
                                ${msg.message}
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${msg.status == 'UNREAD'}">
                                        <span class="badge badge-error">UNREAD</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-success">READ</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="table-actions">
                                <c:if test="${msg.status == 'UNREAD'}">
                                    <form action="${pageContext.request.contextPath}/admin/messages/read" method="get" style="margin:0;">
                                        <input type="hidden" name="id" value="${msg.messageId}">
                                        <button type="submit" class="btn btn-outline btn-sm">Mark Read</button>
                                    </form>
                                </c:if>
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
