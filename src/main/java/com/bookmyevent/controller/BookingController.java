package com.bookmyevent.controller;

import com.bookmyevent.model.Booking;
import com.bookmyevent.model.Event;
import com.bookmyevent.service.BookingService;
import com.bookmyevent.service.EventService;
import com.bookmyevent.util.SessionUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/user/booking/*")
public class BookingController extends HttpServlet {

    private final BookingService bookingService = new BookingService();
    private final EventService   eventService   = new EventService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null) path = "/history";

        switch (path) {
            case "/book":
                int eventId = Integer.parseInt(req.getParameter("eventId"));
                Event event = eventService.getEventById(eventId);
                req.setAttribute("event", event);
                req.getRequestDispatcher("/views/user/bookingTicket.jsp").forward(req, resp);
                break;

            case "/history":
                int userId = SessionUtil.getUser(req).getUserId();
                List<Booking> bookings = bookingService.getBookingsByUser(userId);
                req.setAttribute("bookings", bookings);
                req.getRequestDispatcher("/views/user/bookingHistory.jsp").forward(req, resp);
                break;

            case "/confirm":
                int bookingId = Integer.parseInt(req.getParameter("bookingId"));
                Booking booking = bookingService.getBookingById(bookingId);
                req.setAttribute("booking", booking);
                req.getRequestDispatcher("/views/user/bookingConfirmation.jsp").forward(req, resp);
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/user/booking/history");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        String path = req.getPathInfo();
        if (path == null) path = "/";

        switch (path) {
            case "/book":
                int userId          = SessionUtil.getUser(req).getUserId();
                int eventId         = Integer.parseInt(req.getParameter("eventId"));
                int numberOfTickets = Integer.parseInt(req.getParameter("numberOfTickets"));

                int bookingId = bookingService.createBooking(userId, eventId, numberOfTickets);
                if (bookingId == -1) {
                    req.setAttribute("error", "Unable to create booking.");
                } else if (bookingId == -2) {
                    req.setAttribute("error", "Not enough seats available.");
                } else if (bookingId == -3) {
                    req.setAttribute("error", "You have already booked this event.");
                }

                if (bookingId < 0) {
                    Event event = eventService.getEventById(eventId);
                    req.setAttribute("event", event);
                    req.getRequestDispatcher("/views/user/bookingTicket.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath() + "/user/payment/checkout?bookingId=" + bookingId);
                }
                break;

            case "/cancel":
                int bId     = Integer.parseInt(req.getParameter("bookingId"));
                int uId     = SessionUtil.getUser(req).getUserId();
                boolean ok  = bookingService.cancelBooking(bId, uId);
                req.getSession().setAttribute(ok ? "success" : "error",
                        ok ? "Booking cancelled successfully." : "Failed to cancel booking.");
                resp.sendRedirect(req.getContextPath() + "/user/booking/history");
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/user/booking/history");
        }
    }
}
