package com.bookmyevent.util;

/**
 * EmailUtil - placeholder for booking confirmation emails.
 * To enable real email, configure JavaMail with your SMTP credentials.
 */
public class EmailUtil {

    public static void sendBookingConfirmation(String toEmail, String userName,
                                               String eventName, String bookingId) {
        // TODO: configure JavaMail with your SMTP server
        // For now, print to console (simulates email send)
        System.out.println("=== Booking Confirmation Email ===");
        System.out.println("To      : " + toEmail);
        System.out.println("Name    : " + userName);
        System.out.println("Event   : " + eventName);
        System.out.println("Booking : " + bookingId);
        System.out.println("==================================");
    }

    public static void sendCancellationNotice(String toEmail, String userName,
                                              String eventName) {
        System.out.println("=== Booking Cancellation Email ===");
        System.out.println("To    : " + toEmail);
        System.out.println("Name  : " + userName);
        System.out.println("Event : " + eventName);
        System.out.println("==================================");
    }
}
