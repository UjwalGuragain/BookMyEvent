package com.bookmyevent.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/pages/*")
public class PagesController extends HttpServlet {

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
}
