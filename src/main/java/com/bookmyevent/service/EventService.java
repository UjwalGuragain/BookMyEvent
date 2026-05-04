package com.bookmyevent.service;

import com.bookmyevent.dao.CategoryDAO;
import com.bookmyevent.dao.EventDAO;
import com.bookmyevent.model.Category;
import com.bookmyevent.model.Event;

import java.util.List;

public class EventService {

    private final EventDAO eventDAO = new EventDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    public List<Event> getAllEvents()          { return eventDAO.getAllEvents(); }
    public List<Event> getActiveEvents()       { return eventDAO.getActiveEvents(); }
    public Event getEventById(int id)          { return eventDAO.getEventById(id); }
    public List<Category> getAllCategories()   { return categoryDAO.getAllCategories(); }

    public List<Event> searchEvents(String keyword, String category, String date) {
        return eventDAO.searchEvents(keyword, category, date);
    }

    public String addEvent(Event event) {
        if (event.getTitle() == null || event.getTitle().trim().isEmpty()) return "Event title is required.";
        if (event.getEventDate() == null)   return "Event date is required.";
        if (event.getTicketPrice() <= 0)    return "Ticket price must be greater than zero.";
        if (event.getTotalSeats() <= 0)     return "Total seats must be greater than zero.";
        return eventDAO.addEvent(event) ? "SUCCESS" : "Failed to add event.";
    }

    public String updateEvent(Event event) {
        if (event.getTitle() == null || event.getTitle().trim().isEmpty()) return "Event title is required.";
        return eventDAO.updateEvent(event) ? "SUCCESS" : "Failed to update event.";
    }

    public boolean deleteEvent(int eventId)               { return eventDAO.deleteEvent(eventId); }
    public boolean reduceSeats(int eventId, int count)    { return eventDAO.reduceSeats(eventId, count); }
    public boolean restoreSeats(int eventId, int count)   { return eventDAO.restoreSeats(eventId, count); }
}
