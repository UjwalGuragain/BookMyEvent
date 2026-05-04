package com.bookmyevent.controller;

import com.bookmyevent.model.Event;
import com.bookmyevent.service.EventService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/events/*")
public class EventController extends HttpServlet {

    private final EventService eventService = new EventService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null) path = "/list";

        switch (path) {
            case "/list":
                String keyword  = req.getParameter("keyword");
                String category = req.getParameter("category");
                String date     = req.getParameter("date");

                List<Event> events;
                if ((keyword != null && !keyword.isEmpty()) ||
                        (category != null && !category.isEmpty()) ||
                        (date != null && !date.isEmpty())) {
                    events = eventService.searchEvents(keyword, category, date);
                } else {
                    events = eventService.getActiveEvents();
                }
                req.setAttribute("events", events);
                req.setAttribute("categories", eventService.getAllCategories());
                req.getRequestDispatcher("/views/user/events.jsp").forward(req, resp);
                break;

            case "/detail":
                int eventId = Integer.parseInt(req.getParameter("id"));
                Event event = eventService.getEventById(eventId);
                if (event == null) {
                    resp.sendRedirect(req.getContextPath() + "/events/list");
                    return;
                }
                req.setAttribute("event", event);
                req.getRequestDispatcher("/views/user/eventDetail.jsp").forward(req, resp);
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/events/list");
        }
    }
}
