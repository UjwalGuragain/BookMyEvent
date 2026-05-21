<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 1:01 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/views/common/header.jsp" %>
<%@ include file="/views/common/navbar.jsp" %>

<main class="page-shell">
    <section class="page-hero full-bleed">
        <div class="page-hero-title">My Profile</div>
        <div class="page-hero-subtitle">Manage your personal details and update your password.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/user/booking/history" class="btn btn-hero btn-hero-white">My Bookings</a>
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-outline">Browse Events</a>
        </div>
    </section>

    <div class="stats-strip">
        <div class="stats-strip-card">
            <h4>Member Status</h4>
            <p class="text-muted">Verified profile & secure access</p>
        </div>
        <div class="stats-strip-card">
            <h4>Preferences</h4>
            <p class="text-muted">Concerts, festivals, and workshops</p>
        </div>
        <div class="stats-strip-card">
            <h4>Safety</h4>
            <p class="text-muted">Your data is encrypted and protected</p>
        </div>
    </div>

    <c:if test="${not empty success}">
        <div class="alert alert-success">&#10003; ${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-error">&#10060; ${error}</div>
    </c:if>

    <div class="profile-grid">
        <!-- Update Profile -->
        <div class="card">
            <div class="card-header">
                <div>
                    <div class="profile-avatar">
                        ${fn:substring(user.fullName, 0, 1)}
                    </div>
                    <div class="card-title">${user.fullName}</div>
                    <p class="text-muted" style="font-size:.85rem;">${user.email}</p>
                    <p class="text-muted" style="font-size:.85rem;">
                        Member since: ${user.createdAt}
                    </p>
                </div>
            </div>

            <form action="${pageContext.request.contextPath}/user/profile" method="post"
                  onsubmit="return validateProfileForm()">
                <input type="hidden" name="action" value="updateProfile">
                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <input type="text" id="fullName" name="fullName" value="${user.fullName}" required>
                </div>
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" value="${user.email}" disabled
                           style="background:#f1f5f9;cursor:not-allowed;">
                    <small class="text-muted">Email cannot be changed.</small>
                </div>
                <div class="form-group">
                    <label for="phone">Phone Number</label>
                    <input type="text" id="phone" name="phone" value="${user.phone}"
                           maxlength="10" required>
                </div>
                <button type="submit" class="btn btn-primary">&#10003; Update Profile</button>
            </form>
        </div>

        <!-- Change Password -->
        <div class="card">
            <div class="card-header">
                <div class="card-title">&#128274; Change Password</div>
            </div>

            <form action="${pageContext.request.contextPath}/user/profile" method="post"
                  onsubmit="return validatePasswordForm()">
                <input type="hidden" name="action" value="changePassword">
                <div class="form-group">
                    <label for="currentPassword">Current Password</label>
                    <input type="password" id="currentPassword" name="currentPassword"
                           placeholder="Enter current password" required>
                </div>
                <div class="form-group">
                    <label for="newPassword">New Password</label>
                    <input type="password" id="newPassword" name="newPassword"
                           placeholder="Min 6 characters" required>
                </div>
                <div class="form-group">
                    <label for="confirmPassword">Confirm New Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword"
                           placeholder="Re-enter new password" required>
                </div>
                <button type="submit" class="btn btn-primary">&#128274; Change Password</button>
            </form>

            <hr style="border:none;border-top:1px solid var(--border);margin:24px 0;">

            <h4 style="margin-bottom:12px;font-family:var(--font-head);">Quick Links</h4>
            <div style="display:flex;flex-direction:column;gap:10px;">
                <a href="${pageContext.request.contextPath}/user/booking/history" class="btn btn-outline">
                    &#128195; My Bookings
                </a>
                <a href="${pageContext.request.contextPath}/user/wishlist/list" class="btn btn-outline">
                    &#9825; My Wishlist
                </a>
                <a href="${pageContext.request.contextPath}/auth/logout" class="btn btn-danger">
                    &#128682; Logout
                </a>
            </div>
        </div>
    </div>

    <div class="section">
        <h2 class="section-title">Profile Tips</h2>
        <div class="helper-grid">
            <div class="helper-card">
                <div class="highlight-title">Keep Details Updated</div>
                <p class="text-muted">Accurate contact info keeps bookings smooth.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Secure Passwords</div>
                <p class="text-muted">Use a strong password you don’t reuse elsewhere.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Quick Access</div>
                <p class="text-muted">Jump to bookings and wishlist in one click.</p>
            </div>
        </div>
    </div>

    <div class="section">
        <h2 class="section-title">Account Preferences</h2>
        <div class="helper-grid">
            <div class="helper-card">
                <div class="highlight-title">Booking Alerts</div>
                <p class="text-muted">Stay updated on schedule changes and venue updates.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Contact Accuracy</div>
                <p class="text-muted">We use your phone number for last-minute announcements.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Secure Sessions</div>
                <p class="text-muted">Log out after shared-device use to protect your account.</p>
            </div>
        </div>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/validation.js"></script>
<%@ include file="/views/common/footer.jsp" %>
