package com.bookmyevent.controller;

import com.bookmyevent.model.Event;
import com.bookmyevent.service.EventService;
import com.bookmyevent.service.ReportService;
import com.bookmyevent.service.UserService;
import com.bookmyevent.service.BookingService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

@WebServlet("/admin/*")
public class AdminController extends HttpServlet {

    private final EventService   eventService   = new EventService();
    private final UserService    userService    = new UserService();
    private final BookingService bookingService = new BookingService();
    private final ReportService  reportService  = new ReportService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null) path = "/dashboard";

        switch (path) {
            case "/dashboard":
                req.setAttribute("totalBookings", reportService.getTotalBookings());
                req.setAttribute("totalRevenue",  reportService.getTotalRevenue());
                req.setAttribute("totalUsers",    reportService.getTotalUsers());
                req.setAttribute("totalEvents",   reportService.getTotalEvents());
                req.setAttribute("popularEvents", reportService.getPopularEvents());
                req.getRequestDispatcher("/views/admin/dashboard.jsp").forward(req, resp);
                break;

            case "/events":
                req.setAttribute("events", eventService.getAllEvents());
                req.getRequestDispatcher("/views/admin/manageEvents.jsp").forward(req, resp);
                break;

            case "/events/add":
                req.setAttribute("categories", eventService.getAllCategories());
                req.getRequestDispatcher("/views/admin/addEvent.jsp").forward(req, resp);
                break;

            case "/events/edit":
                int editId = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("event", eventService.getEventById(editId));
                req.setAttribute("categories", eventService.getAllCategories());
                req.getRequestDispatcher("/views/admin/editEvent.jsp").forward(req, resp);
                break;

            case "/events/delete":
                int delId = Integer.parseInt(req.getParameter("id"));
                eventService.deleteEvent(delId);
                resp.sendRedirect(req.getContextPath() + "/admin/events");
                break;

            case "/users":
                req.setAttribute("users", userService.getAllUsers());
                req.getRequestDispatcher("/views/admin/manageUsers.jsp").forward(req, resp);
                break;

            case "/users/block":
                userService.blockUser(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/admin/users");
                break;

            case "/users/unblock":
                userService.unblockUser(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/admin/users");
                break;

            case "/bookings":
                req.setAttribute("bookings", bookingService.getAllBookings());
                req.getRequestDispatcher("/views/admin/manageBookings.jsp").forward(req, resp);
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        String path = req.getPathInfo();
        if (path == null) path = "/dashboard";

        switch (path) {
            case "/events/add":
                Event newEvent = buildEventFromRequest(req);
                String addResult = eventService.addEvent(newEvent);
                if ("SUCCESS".equals(addResult)) {
                    resp.sendRedirect(req.getContextPath() + "/admin/events");
                } else {
                    req.setAttribute("error", addResult);
                    req.setAttribute("categories", eventService.getAllCategories());
                    req.getRequestDispatcher("/views/admin/addEvent.jsp").forward(req, resp);
                }
                break;

            case "/events/edit":
                Event updEvent = buildEventFromRequest(req);
                updEvent.setEventId(Integer.parseInt(req.getParameter("eventId")));
                updEvent.setStatus(req.getParameter("status"));
                String updResult = eventService.updateEvent(updEvent);
                if ("SUCCESS".equals(updResult)) {
                    resp.sendRedirect(req.getContextPath() + "/admin/events");
                } else {
                    req.setAttribute("error", updResult);
                    req.setAttribute("event", updEvent);
                    req.setAttribute("categories", eventService.getAllCategories());
                    req.getRequestDispatcher("/views/admin/editEvent.jsp").forward(req, resp);
                }
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
        }
    }

    private Event buildEventFromRequest(HttpServletRequest req) {
        Event event = new Event();
        event.setTitle(req.getParameter("title"));
        event.setDescription(req.getParameter("description"));
        event.setLocation(req.getParameter("location"));
        event.setEventDate(Date.valueOf(req.getParameter("eventDate")));
        event.setEventTime(Time.valueOf(req.getParameter("eventTime") + ":00"));
        event.setTicketPrice(Double.parseDouble(req.getParameter("ticketPrice")));
        event.setTotalSeats(Integer.parseInt(req.getParameter("totalSeats")));
        event.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
        event.setImagePath(req.getParameter("imagePath"));
        return event;
    }
}
