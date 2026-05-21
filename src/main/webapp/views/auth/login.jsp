<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 12:59 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="/views/common/header.jsp" %>
<%@ include file="/views/common/navbar.jsp" %>

<main class="auth-shell">
  <section class="auth-hero">
    <div class="auth-hero-content">
      <div class="auth-brand">&#127915; BookMyEvent</div>
      <h1>Plan your next experience</h1>
      <p>Discover concerts, workshops, festivals, and more. Book in seconds with secure payments and instant confirmations.</p>
      <ul class="auth-feature-list">
        <li>&#9989; Instant ticket confirmation</li>
        <li>&#128197; Smart date and category filters</li>
        <li>&#128274; Secure checkout and booking history</li>
      </ul>
    </div>
  </section>
  <section class="auth-panel">
    <div class="auth-card">
      <h2>Login to BookMyEvent</h2>
      <p class="auth-subtitle">Welcome back! Sign in to continue booking your favorite events.</p>

      <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
      </c:if>
      <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
      </c:if>

      <form action="${pageContext.request.contextPath}/auth/login" method="post">
        <div class="form-group">
          <label for="email">Email Address</label>
          <input type="email" id="email" name="email" placeholder="Enter your email" required>
        </div>
        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" id="password" name="password" placeholder="Enter your password" required>
        </div>
        <button type="submit" class="btn btn-primary btn-full">Login</button>
      </form>

      <div class="auth-badges">
        <span class="badge">Instant Confirmation</span>
        <span class="badge badge-info">Secure Payments</span>
        <span class="badge badge-success">Verified Events</span>
      </div>

      <div class="auth-divider">Quick help</div>
      <div class="auth-extra">
        <div class="auth-mini-card">
          <h4>Forgot password?</h4>
          <p>Reach support@bookmyevent.com and we will help you regain access.</p>
        </div>
        <div class="auth-mini-card">
          <h4>New to BookMyEvent?</h4>
          <p>Create a free account to manage bookings and wishlists.</p>
        </div>
      </div>
      <p class="auth-link">Don't have an account? <a href="${pageContext.request.contextPath}/auth/register">Register here</a></p>
    </div>
  </section>
</main>

<%@ include file="/views/common/footer.jsp" %>
