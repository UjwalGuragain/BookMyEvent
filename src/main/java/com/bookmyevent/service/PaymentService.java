package com.bookmyevent.service;

import com.bookmyevent.dao.BookingDAO;
import com.bookmyevent.dao.PaymentDAO;
import com.bookmyevent.model.Payment;

public class PaymentService {

    private final PaymentDAO paymentDAO = new PaymentDAO();
    private final BookingDAO bookingDAO = new BookingDAO();

    public boolean processPayment(int bookingId, int userId, double amount, String method) {
        Payment payment = new Payment();
        payment.setBookingId(bookingId);
        payment.setUserId(userId);
        payment.setAmount(amount);
        payment.setPaymentMethod(normalizeMethod(method));
        payment.setStatus("SUCCESS");

        boolean paid = paymentDAO.createPayment(payment);
        if (paid) {
            bookingDAO.updateStatus(bookingId, "CONFIRMED");
        }
        return paid;
    }

    private String normalizeMethod(String method) {
        if (method == null) return "ESEWA";
        String normalized = method.trim().toUpperCase();
        return normalized.isEmpty() ? "ESEWA" : normalized;
    }

    public Payment getPaymentByBookingId(int bookingId) {
        return paymentDAO.getPaymentByBookingId(bookingId);
    }
}
