package com.bookmyevent.model;

import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;

public class Event {

    private int eventId;
    private String title;
    private String description;
    private String location;
    private Date eventDate;
    private Time eventTime;
    private double ticketPrice;
    private int totalSeats;
    private int availableSeats;
    private int categoryId;
    private String categoryName;   // joined from category table
    private String imagePath;
    private String status;         // ACTIVE or CANCELLED
    private Timestamp createdAt;

    public Event() {}

    // Getters and Setters
    public int getEventId()                      { return eventId; }
    public void setEventId(int eventId)          { this.eventId = eventId; }

    public String getTitle()                     { return title; }
    public void setTitle(String title)           { this.title = title; }

    public String getDescription()                       { return description; }
    public void setDescription(String description)       { this.description = description; }

    public String getLocation()                      { return location; }
    public void setLocation(String location)         { this.location = location; }

    public Date getEventDate()                       { return eventDate; }
    public void setEventDate(Date eventDate)         { this.eventDate = eventDate; }

    public Time getEventTime()                       { return eventTime; }
    public void setEventTime(Time eventTime)         { this.eventTime = eventTime; }

    public double getTicketPrice()                           { return ticketPrice; }
    public void setTicketPrice(double ticketPrice)           { this.ticketPrice = ticketPrice; }

    public int getTotalSeats()                       { return totalSeats; }
    public void setTotalSeats(int totalSeats)        { this.totalSeats = totalSeats; }

    public int getAvailableSeats()                           { return availableSeats; }
    public void setAvailableSeats(int availableSeats)        { this.availableSeats = availableSeats; }

    public int getCategoryId()                       { return categoryId; }
    public void setCategoryId(int categoryId)        { this.categoryId = categoryId; }

    public String getCategoryName()                          { return categoryName; }
    public void setCategoryName(String categoryName)         { this.categoryName = categoryName; }

    public String getImagePath()                         { return imagePath; }
    public void setImagePath(String imagePath)           { this.imagePath = imagePath; }

    public String getStatus()                    { return status; }
    public void setStatus(String status)         { this.status = status; }

    public Timestamp getCreatedAt()                      { return createdAt; }
    public void setCreatedAt(Timestamp createdAt)        { this.createdAt = createdAt; }
}
