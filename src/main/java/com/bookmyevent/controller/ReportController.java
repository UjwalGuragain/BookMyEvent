package com.bookmyevent.controller;

import com.bookmyevent.service.ReportService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/reports")
public class ReportController extends HttpServlet {

    private final ReportService reportService = new ReportService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("totalBookings", reportService.getTotalBookings());
        req.setAttribute("totalRevenue",  reportService.getTotalRevenue());
        req.setAttribute("totalUsers",    reportService.getTotalUsers());
        req.setAttribute("totalEvents",   reportService.getTotalEvents());
        req.setAttribute("popularEvents", reportService.getPopularEvents());
        req.getRequestDispatcher("/views/admin/reports.jsp").forward(req, resp);
    }
}
