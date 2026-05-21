<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 12:59 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:if test="${sessionScope.role != 'ADMIN'}">
  <div class="festival-bar">
    <span>Festive Season Specials: Early-bird tickets, VIP passes, and limited-time bundles!</span>
  </div>
</c:if>
<nav class="navbar">
  <div class="nav-brand">
    <a href="${pageContext.request.contextPath}/home">&#127915; BookMyEvent</a>
  </div>
  <button class="nav-toggle" id="hamburger" aria-label="Toggle navigation" aria-expanded="false">
    <span></span>
  </button>
  <ul class="nav-links">
    <c:choose>
      <c:when test="${sessionScope.role == 'ADMIN'}">
        <li><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/events">Events</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/bookings">Bookings</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/users">Users</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/messages">Messages</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/reports">Reports</a></li>
        <li><a href="${pageContext.request.contextPath}/auth/logout" class="btn btn-outline">Logout</a></li>
      </c:when>
      <c:when test="${not empty sessionScope.loggedInUser}">
        <li><a href="${pageContext.request.contextPath}/events/list">Events</a></li>
        <li><a href="${pageContext.request.contextPath}/user/wishlist/list">Wishlist</a></li>
        <li><a href="${pageContext.request.contextPath}/user/booking/history">My Bookings</a></li>
        <li><a href="${pageContext.request.contextPath}/user/profile">Profile</a></li>
        <li><a href="${pageContext.request.contextPath}/auth/logout" class="btn btn-outline">Logout</a></li>
      </c:when>
      <c:otherwise>
        <li><a href="${pageContext.request.contextPath}/events/list">Events</a></li>
        <li><a href="${pageContext.request.contextPath}/pages/about">About</a></li>
        <li><a href="${pageContext.request.contextPath}/pages/contact">Contact</a></li>
        <li><a href="${pageContext.request.contextPath}/auth/login" class="btn btn-primary">Login</a></li>
        <li><a href="${pageContext.request.contextPath}/auth/register" class="btn btn-outline">Register</a></li>
      </c:otherwise>
    </c:choose>
  </ul>
</nav>
