package com.bookmyevent.service;

import com.bookmyevent.dao.BookingDAO;
import com.bookmyevent.dao.EventDAO;
import com.bookmyevent.model.Booking;
import com.bookmyevent.model.Event;

import java.util.List;

public class BookingService {

    private final BookingDAO bookingDAO = new BookingDAO();
    private final EventDAO   eventDAO   = new EventDAO();

    public int createBooking(int userId, int eventId, int numberOfTickets) {
        Event event = eventDAO.getEventById(eventId);
        if (event == null)                              return -1;
        if (event.getAvailableSeats() < numberOfTickets) return -2; // not enough seats

        Booking booking = new Booking();
        booking.setUserId(userId);
        booking.setEventId(eventId);
        booking.setNumberOfTickets(numberOfTickets);
        booking.setTotalAmount(event.getTicketPrice() * numberOfTickets);

        int bookingId = bookingDAO.createBooking(booking);
        if (bookingId > 0) {
            eventDAO.reduceSeats(eventId, numberOfTickets);
        }
        return bookingId;
    }

    public boolean confirmBooking(int bookingId) {
        return bookingDAO.updateStatus(bookingId, "CONFIRMED");
    }

    public boolean cancelBooking(int bookingId, int userId) {
        Booking booking = bookingDAO.getBookingById(bookingId);
        if (booking == null || booking.getUserId() != userId) return false;
        if ("CANCELLED".equals(booking.getStatus())) return false;
        boolean cancelled = bookingDAO.updateStatus(bookingId, "CANCELLED");
        if (cancelled) {
            eventDAO.restoreSeats(booking.getEventId(), booking.getNumberOfTickets());
        }
        return cancelled;
    }

    public Booking getBookingById(int bookingId)        { return bookingDAO.getBookingById(bookingId); }
    public List<Booking> getBookingsByUser(int userId)  { return bookingDAO.getBookingsByUser(userId); }
    public List<Booking> getAllBookings()               { return bookingDAO.getAllBookings(); }
}
