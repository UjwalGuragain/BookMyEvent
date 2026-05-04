package com.bookmyevent.model;

import java.sql.Timestamp;

public class Payment {

    private int paymentId;
    private int bookingId;
    private int userId;
    private double amount;
    private String paymentMethod;   // CASH, CARD, ESEWA, etc.
    private String status;          // SUCCESS, FAILED, PENDING
    private Timestamp paymentDate;

    public Payment() {}

    // Getters and Setters
    public int getPaymentId()                        { return paymentId; }
    public void setPaymentId(int paymentId)          { this.paymentId = paymentId; }

    public int getBookingId()                        { return bookingId; }
    public void setBookingId(int bookingId)          { this.bookingId = bookingId; }

    public int getUserId()                   { return userId; }
    public void setUserId(int userId)        { this.userId = userId; }

    public double getAmount()                    { return amount; }
    public void setAmount(double amount)         { this.amount = amount; }

    public String getPaymentMethod()                             { return paymentMethod; }
    public void setPaymentMethod(String paymentMethod)           { this.paymentMethod = paymentMethod; }

    public String getStatus()                    { return status; }
    public void setStatus(String status)         { this.status = status; }

    public Timestamp getPaymentDate()                        { return paymentDate; }
    public void setPaymentDate(Timestamp paymentDate)        { this.paymentDate = paymentDate; }
}
