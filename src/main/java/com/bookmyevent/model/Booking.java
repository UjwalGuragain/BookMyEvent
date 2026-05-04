package com.bookmyevent.model;

import java.sql.Timestamp;

public class Booking {

    private int bookingId;
    private int userId;
    private int eventId;
    private int numberOfTickets;
    private double totalAmount;
    private String status;          // CONFIRMED, CANCELLED, PENDING
    private Timestamp bookingDate;

    // Joined fields for display
    private String eventTitle;
    private String eventLocation;
    private String eventDate;
    private String userFullName;
    private String userEmail;

    public Booking() {}

    // Getters and Setters
    public int getBookingId()                        { return bookingId; }
    public void setBookingId(int bookingId)          { this.bookingId = bookingId; }

    public int getUserId()                   { return userId; }
    public void setUserId(int userId)        { this.userId = userId; }

    public int getEventId()                  { return eventId; }
    public void setEventId(int eventId)      { this.eventId = eventId; }

    public int getNumberOfTickets()                          { return numberOfTickets; }
    public void setNumberOfTickets(int numberOfTickets)      { this.numberOfTickets = numberOfTickets; }

    public double getTotalAmount()                           { return totalAmount; }
    public void setTotalAmount(double totalAmount)           { this.totalAmount = totalAmount; }

    public String getStatus()                    { return status; }
    public void setStatus(String status)         { this.status = status; }

    public Timestamp getBookingDate()                        { return bookingDate; }
    public void setBookingDate(Timestamp bookingDate)        { this.bookingDate = bookingDate; }

    public String getEventTitle()                        { return eventTitle; }
    public void setEventTitle(String eventTitle)         { this.eventTitle = eventTitle; }

    public String getEventLocation()                             { return eventLocation; }
    public void setEventLocation(String eventLocation)           { this.eventLocation = eventLocation; }

    public String getEventDate()                         { return eventDate; }
    public void setEventDate(String eventDate)           { this.eventDate = eventDate; }

    public String getUserFullName()                          { return userFullName; }
    public void setUserFullName(String userFullName)         { this.userFullName = userFullName; }

    public String getUserEmail()                         { return userEmail; }
    public void setUserEmail(String userEmail)           { this.userEmail = userEmail; }
}
