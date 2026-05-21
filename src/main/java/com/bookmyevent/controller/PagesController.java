package com.bookmyevent.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import com.bookmyevent.model.ContactMessage;
import com.bookmyevent.service.ContactMessageService;

@WebServlet("/pages/*")
public class PagesController extends HttpServlet {

    private final ContactMessageService messageService = new ContactMessageService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null || "/".equals(path)) {
            path = "/about";
        }

        switch (path) {
            case "/about":
                req.getRequestDispatcher("/views/static/about.jsp").forward(req, resp);
                break;
            case "/contact":
                req.getRequestDispatcher("/views/static/contact.jsp").forward(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/home");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        
        if ("/contact".equals(path)) {
            ContactMessage msg = new ContactMessage();
            msg.setName(req.getParameter("name"));
            msg.setEmail(req.getParameter("email"));
            msg.setSubject(req.getParameter("subject"));
            msg.setMessage(req.getParameter("message"));

            String result = messageService.submitMessage(msg);
            if ("SUCCESS".equals(result)) {
                req.setAttribute("success", "Your message has been sent successfully. We will get back to you soon!");
            } else {
                req.setAttribute("error", result);
                // Retain entered values on error
                req.setAttribute("param", req.getParameterMap());
            }
            req.getRequestDispatcher("/views/static/contact.jsp").forward(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/home");
        }
    }
}
