package com.bookmyevent.controller;

import com.bookmyevent.model.Booking;
import com.bookmyevent.service.BookingService;
import com.bookmyevent.service.PaymentService;
import com.bookmyevent.util.SessionUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/user/payment/*")
public class PaymentController extends HttpServlet {

    private final PaymentService paymentService = new PaymentService();
    private final BookingService bookingService = new BookingService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int bookingId = Integer.parseInt(req.getParameter("bookingId"));
        Booking booking = bookingService.getBookingById(bookingId);
        req.setAttribute("booking", booking);
        req.getRequestDispatcher("/views/user/payment.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        int    bookingId = Integer.parseInt(req.getParameter("bookingId"));
        int    userId    = SessionUtil.getUser(req).getUserId();
        double amount    = Double.parseDouble(req.getParameter("amount"));
        String method    = req.getParameter("paymentMethod");

        boolean success = paymentService.processPayment(bookingId, userId, amount, method);
        if (success) {
            resp.sendRedirect(req.getContextPath() + "/user/booking/confirm?bookingId=" + bookingId);
        } else {
            resp.sendRedirect(req.getContextPath() + "/user/payment/checkout?bookingId=" + bookingId + "&error=Payment failed.");
        }
    }
}
