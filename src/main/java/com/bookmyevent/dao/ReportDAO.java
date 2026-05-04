package com.bookmyevent.dao;

import com.bookmyevent.util.DBConnection;

import java.sql.*;
import java.util.*;

public class ReportDAO {

    public int getTotalBookings() {
        return getSingleInt("SELECT COUNT(*) FROM bookings WHERE status = 'CONFIRMED'");
    }

    public double getTotalRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM bookings WHERE status = 'CONFIRMED'";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getTotalUsers() {
        return getSingleInt("SELECT COUNT(*) FROM users WHERE role = 'USER'");
    }

    public int getTotalEvents() {
        return getSingleInt("SELECT COUNT(*) FROM events WHERE status = 'ACTIVE'");
    }

    public List<Map<String, Object>> getPopularEvents() {
        List<Map<String, Object>> result = new ArrayList<>();
        String sql = "SELECT e.title, COUNT(b.booking_id) AS booking_count, SUM(b.total_amount) AS revenue FROM bookings b JOIN events e ON b.event_id = e.event_id WHERE b.status = 'CONFIRMED' GROUP BY e.event_id ORDER BY booking_count DESC LIMIT 5";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Map<String, Object> row = new LinkedHashMap<>();
                row.put("title", rs.getString("title"));
                row.put("bookingCount", rs.getInt("booking_count"));
                row.put("revenue", rs.getDouble("revenue"));
                result.add(row);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }

    private int getSingleInt(String sql) {
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}
