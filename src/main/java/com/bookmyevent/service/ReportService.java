package com.bookmyevent.service;

import com.bookmyevent.dao.ReportDAO;

import java.util.List;
import java.util.Map;

public class ReportService {

    private final ReportDAO reportDAO = new ReportDAO();

    public int getTotalBookings()               { return reportDAO.getTotalBookings(); }
    public double getTotalRevenue()             { return reportDAO.getTotalRevenue(); }
    public int getTotalUsers()                  { return reportDAO.getTotalUsers(); }
    public int getTotalEvents()                 { return reportDAO.getTotalEvents(); }
    public List<Map<String, Object>> getPopularEvents() { return reportDAO.getPopularEvents(); }
}
