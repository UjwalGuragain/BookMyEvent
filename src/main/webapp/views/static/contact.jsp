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
        <div class="page-hero-title">&#128222; Contact Us</div>
        <div class="page-hero-subtitle">Have a question or feedback? We'd love to hear from you.</div>
        <div class="page-hero-actions">
            <a href="${pageContext.request.contextPath}/events/list" class="btn btn-hero btn-hero-white">Browse Events</a>
            <a href="${pageContext.request.contextPath}/pages/about" class="btn btn-hero btn-hero-outline">About Us</a>
        </div>
    </section>

    <div class="contact-grid">

        <!-- Contact Form -->
        <div class="card">
            <h2 class="card-title">Send Us a Message</h2>

            <c:if test="${not empty success}">
                <div class="alert alert-success" style="margin-top:16px;">${success}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-error" style="margin-top:16px;">${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/pages/contact" method="post"
                  style="margin-top:20px;" id="contactForm">
                <div class="form-group">
                    <label for="name">Your Name</label>
                    <input type="text" id="name" name="name" placeholder="Full name"
                           value="${param.name}" required>
                </div>
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="your@email.com"
                           value="${param.email}" required>
                </div>
                <div class="form-group">
                    <label for="subject">Subject</label>
                    <input type="text" id="subject" name="subject" placeholder="How can we help?"
                           value="${param.subject}" required>
                </div>
                <div class="form-group">
                    <label for="message">Message</label>
                    <textarea id="message" name="message" rows="5"
                              placeholder="Write your message here..." required
                              style="width:100%;padding:10px 14px;border:1px solid var(--border);
                                     border-radius:var(--radius-sm);font-family:var(--font-body);
                                     font-size:.95rem;resize:vertical;background:var(--bg);
                                     color:var(--text);">${param.message}</textarea>
                </div>
                <button type="submit" class="btn btn-primary btn-full">&#128231; Send Message</button>
            </form>
        </div>

        <!-- Contact Info -->
        <div>
            <div class="card" style="margin-bottom:20px;">
                <h2 class="card-title">Get in Touch</h2>
                <div class="info-list" style="margin-top:16px;">

                    <div class="info-item">
                        <div class="info-icon">&#127968;</div>
                        <div>
                            <div style="font-weight:600;color:var(--text);">Address</div>
                            <div style="color:var(--text-muted);font-size:.9rem;margin-top:2px;">
                                Sukuna-01<br>
                                Biratchwok, Morang, Koshi Province<br>
                                Nepal
                            </div>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">&#128231;</div>
                        <div>
                            <div style="font-weight:600;color:var(--text);">Email</div>
                            <div style="color:var(--text-muted);font-size:.9rem;margin-top:2px;">
                                support@bookmyevent.com
                            </div>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">&#128222;</div>
                        <div>
                            <div style="font-weight:600;color:var(--text);">Phone</div>
                            <div style="color:var(--text-muted);font-size:.9rem;margin-top:2px;">
                                +977-021-545832
                            </div>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">&#128336;</div>
                        <div>
                            <div style="font-weight:600;color:var(--text);">Office Hours</div>
                            <div style="color:var(--text-muted);font-size:.9rem;margin-top:2px;">
                                Sunday – Friday: 9:00 AM – 5:00 PM<br>
                                Saturday: 11: 00 AM - 5:00 PM
                            </div>
                        </div>
                    </div>

                </div>
            </div>

            <!-- FAQ -->
            <div class="card">
                <h2 class="card-title">Frequently Asked Questions</h2>
                <div style="margin-top:16px;display:flex;flex-direction:column;gap:14px;">

                    <div>
                        <div style="font-weight:600;color:var(--text);">How do I cancel a booking?</div>
                        <div style="color:var(--text-muted);font-size:.875rem;margin-top:4px;">
                            Go to <em>My Bookings</em> in your profile and click <strong>Cancel</strong>
                            next to the booking you wish to cancel.
                        </div>
                    </div>

                    <div>
                        <div style="font-weight:600;color:var(--text);">Can I book multiple tickets at once?</div>
                        <div style="color:var(--text-muted);font-size:.875rem;margin-top:4px;">
                            Yes! During the booking process simply enter the number of tickets
                            you need — subject to available seats.
                        </div>
                    </div>

                    <div>
                        <div style="font-weight:600;color:var(--text);">What payment methods are accepted?</div>
                        <div style="color:var(--text-muted);font-size:.875rem;margin-top:4px;">
                            We accept Cash, Card, and eSewa payments at checkout.
                        </div>
                    </div>

                    <div>
                        <div style="font-weight:600;color:var(--text);">How do I add an event to my Wishlist?</div>
                        <div style="color:var(--text-muted);font-size:.875rem;margin-top:4px;">
                            Open any event's detail page and click the
                            <strong>&#9825; Add to Wishlist</strong> button. You must be logged in.
                        </div>
                    </div>

                </div>
            </div>
        </div>

    </div><!-- /grid -->

</main>

<%@ include file="/views/common/footer.jsp" %>
