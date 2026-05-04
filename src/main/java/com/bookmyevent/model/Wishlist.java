package com.bookmyevent.model;

import java.sql.Timestamp;

public class Wishlist {

    private int wishlistId;
    private int userId;
    private int eventId;
    private Timestamp addedAt;

    // Joined fields
    private String eventTitle;
    private String eventDate;
    private String eventLocation;
    private double ticketPrice;

    public Wishlist() {}

    public int getWishlistId()                           { return wishlistId; }
    public void setWishlistId(int wishlistId)            { this.wishlistId = wishlistId; }

    public int getUserId()                   { return userId; }
    public void setUserId(int userId)        { this.userId = userId; }

    public int getEventId()                  { return eventId; }
    public void setEventId(int eventId)      { this.eventId = eventId; }

    public Timestamp getAddedAt()                    { return addedAt; }
    public void setAddedAt(Timestamp addedAt)        { this.addedAt = addedAt; }

    public String getEventTitle()                        { return eventTitle; }
    public void setEventTitle(String eventTitle)         { this.eventTitle = eventTitle; }

    public String getEventDate()                         { return eventDate; }
    public void setEventDate(String eventDate)           { this.eventDate = eventDate; }

    public String getEventLocation()                             { return eventLocation; }
    public void setEventLocation(String eventLocation)           { this.eventLocation = eventLocation; }

    public double getTicketPrice()                           { return ticketPrice; }
    public void setTicketPrice(double ticketPrice)           { this.ticketPrice = ticketPrice; }
}
