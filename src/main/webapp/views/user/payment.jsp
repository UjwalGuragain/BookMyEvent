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
        <div class="page-hero-title">Secure Payment</div>
        <div class="page-hero-subtitle">Choose a payment method to complete your booking.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/user/booking/history" class="btn btn-hero btn-hero-white">My Bookings</a>
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-outline">Browse Events</a>
        </div>
    </section>

    <div class="stats-strip">
        <div class="stats-strip-card">
            <h4>Encrypted Checkout</h4>
            <p class="text-muted">Your details are protected end-to-end.</p>
        </div>
        <div class="stats-strip-card">
            <h4>Instant Confirmation</h4>
            <p class="text-muted">Ticket delivered as soon as payment is done.</p>
        </div>
        <div class="stats-strip-card">
            <h4>Multiple Options</h4>
            <p class="text-muted">Pay with wallet, card, or cash.</p>
        </div>
    </div>

    <div class="payment-card">
        <h2 class="page-title" style="margin-bottom:4px;">&#128179; Secure Payment</h2>
        <p class="text-muted" style="margin-bottom:24px;">Complete your booking by selecting a payment method.</p>

        <c:if test="${not empty param.error}">
            <div class="alert alert-error">${param.error}</div>
        </c:if>

        <c:if test="${not empty booking}">
            <!-- Booking Summary -->
            <div class="section-card" style="background:var(--primary-light);margin-bottom:24px;">
                <p style="font-size:.8rem;color:var(--primary);font-weight:600;text-transform:uppercase;letter-spacing:.5px;">Booking Summary</p>
                <h3 style="font-family:var(--font-head);font-size:1.1rem;margin:6px 0;">${booking.eventTitle}</h3>
                <p class="event-meta">&#128197; ${booking.eventDate}</p>
                <p class="event-meta">&#128205; ${booking.eventLocation}</p>
                <p class="event-meta" style="margin-top:6px;">
                    Tickets: <strong>${booking.numberOfTickets}</strong>
                </p>
                <hr style="border:none;border-top:1px dashed var(--border);margin:12px 0;">
                <div class="flex-between">
                    <span class="fw-bold">Total:</span>
                    <span style="font-family:var(--font-head);font-size:1.3rem;font-weight:800;color:var(--primary);">
                        NPR <fmt:formatNumber value="${booking.totalAmount}" pattern="#,##0.00"/>
                    </span>
                </div>
            </div>

            <form action="${pageContext.request.contextPath}/user/payment/checkout" method="post">
                <input type="hidden" name="bookingId" value="${booking.bookingId}">
                <input type="hidden" name="amount" value="${booking.totalAmount}">

                <div class="form-group">
                    <label>Select Payment Method</label>
                    <div class="payment-methods">
                        <label class="payment-method-option selected">
                            <input type="radio" name="paymentMethod" value="ESEWA" checked>
                            <div class="method-icon">&#128136;</div>
                            <div class="method-label">eSewa</div>
                        </label>
                        <label class="payment-method-option">
                            <input type="radio" name="paymentMethod" value="KHALTI">
                            <div class="method-icon">&#128176;</div>
                            <div class="method-label">Khalti</div>
                        </label>
                        <label class="payment-method-option">
                            <input type="radio" name="paymentMethod" value="CARD">
                            <div class="method-icon">&#128179;</div>
                            <div class="method-label">Card</div>
                        </label>
                        <label class="payment-method-option">
                            <input type="radio" name="paymentMethod" value="CASH">
                            <div class="method-icon">&#128181;</div>
                            <div class="method-label">Cash</div>
                        </label>
                    </div>
                </div>

                <div style="background:var(--bg);border-radius:var(--radius-sm);padding:12px 16px;margin-bottom:20px;font-size:.82rem;color:var(--text-muted);">
                    &#128274; Your payment is processed securely. This is a simulated payment for demonstration purposes.
                </div>

                <button type="submit" class="btn btn-primary btn-full" style="font-size:1rem;padding:14px;">
                    &#10003; Confirm Payment &mdash;
                    NPR <fmt:formatNumber value="${booking.totalAmount}" pattern="#,##0.00"/>
                </button>
            </form>
        </c:if>

        <c:if test="${empty booking}">
            <div class="alert alert-error">Booking not found. Please try again.</div>
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-outline btn-full">Browse Events</a>
        </c:if>
    </div>

    <div class="section">
        <h2 class="section-title">Payment Tips</h2>
        <div class="helper-grid">
            <div class="helper-card">
                <div class="highlight-title">Keep Your Receipt</div>
                <p class="text-muted">Use it to verify your booking if needed.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Stable Connection</div>
                <p class="text-muted">Avoid interruptions during checkout.</p>
            </div>
            <div class="helper-card">
                <div class="highlight-title">Need Support?</div>
                <p class="text-muted">Contact us if the payment fails.</p>
            </div>
        </div>
    </div>

    <div class="info-panel">
        <h3 class="section-title" style="font-size:1.3rem;margin-bottom:10px;">Security &amp; Refunds</h3>
        <p class="text-muted">Payments are processed securely. Refunds depend on organizer policy.</p>
        <div class="ticket-tips">
            <span class="ticket-tip">Do not refresh during checkout</span>
            <span class="ticket-tip">Keep payment reference</span>
            <span class="ticket-tip">Contact support for issues</span>
        </div>
    </div>
</main>

<%@ include file="/views/common/footer.jsp" %>
