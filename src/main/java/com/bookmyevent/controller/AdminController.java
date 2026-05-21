package com.bookmyevent.controller;

import com.bookmyevent.model.Event;
import com.bookmyevent.service.EventService;
import com.bookmyevent.service.ReportService;
import com.bookmyevent.service.UserService;
import com.bookmyevent.service.BookingService;
import com.bookmyevent.service.ContactMessageService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import jakarta.servlet.annotation.MultipartConfig;

import java.io.File;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.UUID;
import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

@WebServlet("/admin/*")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, maxFileSize = 1024 * 1024 * 5, maxRequestSize = 1024 * 1024 * 10)
public class AdminController extends HttpServlet {

    private final EventService   eventService   = new EventService();
    private final UserService    userService    = new UserService();
    private final BookingService bookingService = new BookingService();
    private final ReportService  reportService  = new ReportService();
    private final ContactMessageService messageService = new ContactMessageService();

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

            case "/messages":
                req.setAttribute("messages", messageService.getAllMessages());
                req.getRequestDispatcher("/views/admin/messages.jsp").forward(req, resp);
                break;

            case "/messages/read":
                messageService.markAsRead(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/admin/messages");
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

    private Event buildEventFromRequest(HttpServletRequest req) throws ServletException, IOException {
        Event event = new Event();
        event.setTitle(req.getParameter("title"));
        event.setDescription(req.getParameter("description"));
        event.setLocation(req.getParameter("location"));
        event.setEventDate(Date.valueOf(req.getParameter("eventDate")));
        event.setEventTime(Time.valueOf(req.getParameter("eventTime") + ":00"));
        event.setTicketPrice(Double.parseDouble(req.getParameter("ticketPrice")));
        event.setTotalSeats(Integer.parseInt(req.getParameter("totalSeats")));
        event.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
        
        Part filePart = req.getPart("imageFile");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = UUID.randomUUID().toString() + "_" + getSubmittedFileName(filePart);
            
            // Save to src dir so it persists across rebuilds
            String uploadPathSrc = "e:\\BookMyEvent\\src\\main\\webapp\\assets\\images\\events";
            File uploadDirSrc = new File(uploadPathSrc);
            if (!uploadDirSrc.exists()) uploadDirSrc.mkdirs();
            
            File fileSrc = new File(uploadDirSrc, fileName);
            try (InputStream input = filePart.getInputStream()) {
                Files.copy(input, fileSrc.toPath(), StandardCopyOption.REPLACE_EXISTING);
            }
            
            // Save to target dir so it reflects immediately
            String uploadPathTarget = req.getServletContext().getRealPath("/assets/images/events");
            if (uploadPathTarget != null) {
                File uploadDirTarget = new File(uploadPathTarget);
                if (!uploadDirTarget.exists()) uploadDirTarget.mkdirs();
                File fileTarget = new File(uploadDirTarget, fileName);
                try (InputStream input = filePart.getInputStream()) {
                    Files.copy(input, fileTarget.toPath(), StandardCopyOption.REPLACE_EXISTING);
                }
            }
            event.setImagePath(fileName);
        } else {
            event.setImagePath(req.getParameter("currentImagePath"));
        }
        return event;
    }

    private String getSubmittedFileName(Part part) {
        for (String cd : part.getHeader("content-disposition").split(";")) {
            if (cd.trim().startsWith("filename")) {
                String fileName = cd.substring(cd.indexOf('=') + 1).trim().replace("\"", "");
                return fileName.substring(fileName.lastIndexOf('/') + 1).substring(fileName.lastIndexOf('\\') + 1);
            }
        }
        return null;
    }
}
