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
      <h1>Create your event hub</h1>
      <p>Save your favorites, manage bookings, and get instant confirmations for every ticket you reserve.</p>
      <ul class="auth-feature-list">
        <li>&#9989; Personalized wishlists</li>
        <li>&#128176; Transparent pricing and seats</li>
        <li>&#128101; Profile and booking history</li>
      </ul>
    </div>
  </section>
  <section class="auth-panel">
    <div class="auth-card">
      <h2>Create an Account</h2>
      <p class="auth-subtitle">Join BookMyEvent and start booking unforgettable experiences.</p>

      <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
      </c:if>

      <form action="${pageContext.request.contextPath}/auth/register" method="post" onsubmit="return validateRegister()">
        <div class="form-group">
          <label for="fullName">Full Name</label>
          <input type="text" id="fullName" name="fullName" placeholder="Enter your full name" required>
        </div>
        <div class="form-group">
          <label for="email">Email Address</label>
          <input type="email" id="email" name="email" placeholder="Enter your email" required>
        </div>
        <div class="form-group">
          <label for="phone">Phone Number</label>
          <input type="text" id="phone" name="phone" placeholder="10-digit phone number" maxlength="10" required>
        </div>
        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" id="password" name="password" placeholder="Min 6 characters" required>
        </div>
        <div class="form-group">
          <label for="confirmPassword">Confirm Password</label>
          <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Re-enter your password" required>
        </div>
        <button type="submit" class="btn btn-primary btn-full">Register</button>
      </form>

      <div class="auth-badges">
        <span class="badge">Personalized Wishlist</span>
        <span class="badge badge-info">Booking History</span>
        <span class="badge badge-success">Member Rewards</span>
      </div>

      <div class="auth-divider">Getting started</div>
      <div class="auth-extra">
        <div class="auth-mini-card">
          <h4>Verify your email</h4>
          <p>We send booking updates and e-tickets to your inbox.</p>
        </div>
        <div class="auth-mini-card">
          <h4>Track your favorites</h4>
          <p>Add events to your wishlist and book them anytime.</p>
        </div>
      </div>
      <p class="auth-link">Already have an account? <a href="${pageContext.request.contextPath}/auth/login">Login here</a></p>
    </div>
  </section>
</main>

<script src="${pageContext.request.contextPath}/assets/js/validation.js"></script>
<%@ include file="/views/common/footer.jsp" %>
