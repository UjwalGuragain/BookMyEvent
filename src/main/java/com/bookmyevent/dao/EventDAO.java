package com.bookmyevent.dao;

import com.bookmyevent.model.Event;
import com.bookmyevent.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDAO {

    public boolean addEvent(Event event) {
        String sql = "INSERT INTO events (title, description, location, event_date, event_time, ticket_price, total_seats, available_seats, category_id, image_path, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'ACTIVE')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, event.getTitle());
            ps.setString(2, event.getDescription());
            ps.setString(3, event.getLocation());
            ps.setDate(4, event.getEventDate());
            ps.setTime(5, event.getEventTime());
            ps.setDouble(6, event.getTicketPrice());
            ps.setInt(7, event.getTotalSeats());
            ps.setInt(8, event.getTotalSeats()); // initially available = total
            ps.setInt(9, event.getCategoryId());
            ps.setString(10, event.getImagePath());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateEvent(Event event) {
        String sql = "UPDATE events SET title=?, description=?, location=?, event_date=?, event_time=?, ticket_price=?, total_seats=?, category_id=?, image_path=?, status=? WHERE event_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, event.getTitle());
            ps.setString(2, event.getDescription());
            ps.setString(3, event.getLocation());
            ps.setDate(4, event.getEventDate());
            ps.setTime(5, event.getEventTime());
            ps.setDouble(6, event.getTicketPrice());
            ps.setInt(7, event.getTotalSeats());
            ps.setInt(8, event.getCategoryId());
            ps.setString(9, event.getImagePath());
            ps.setString(10, event.getStatus());
            ps.setInt(11, event.getEventId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteEvent(int eventId) {
        String sql = "DELETE FROM events WHERE event_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, eventId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Event getEventById(int eventId) {
        String sql = "SELECT e.*, c.category_name FROM events e LEFT JOIN categories c ON e.category_id = c.category_id WHERE e.event_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, eventId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapEvent(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Event> getAllEvents() {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.*, c.category_name FROM events e LEFT JOIN categories c ON e.category_id = c.category_id ORDER BY e.event_date ASC";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) events.add(mapEvent(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }

    public List<Event> getActiveEvents() {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.*, c.category_name FROM events e LEFT JOIN categories c ON e.category_id = c.category_id WHERE e.status = 'ACTIVE' ORDER BY e.event_date ASC";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) events.add(mapEvent(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }

    public List<Event> searchEvents(String keyword, String category, String date) {
        List<Event> events = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT e.*, c.category_name FROM events e LEFT JOIN categories c ON e.category_id = c.category_id WHERE e.status = 'ACTIVE'");
        List<Object> params = new ArrayList<>();
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (e.title LIKE ? OR e.location LIKE ?)");
            params.add("%" + keyword + "%");
            params.add("%" + keyword + "%");
        }
        if (category != null && !category.trim().isEmpty()) {
            sql.append(" AND e.category_id = ?");
            params.add(Integer.parseInt(category));
        }
        if (date != null && !date.trim().isEmpty()) {
            sql.append(" AND e.event_date = ?");
            params.add(Date.valueOf(date));
        }
        sql.append(" ORDER BY e.event_date ASC");
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) events.add(mapEvent(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }

    public boolean reduceSeats(int eventId, int count) {
        String sql = "UPDATE events SET available_seats = available_seats - ? WHERE event_id = ? AND available_seats >= ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, count);
            ps.setInt(2, eventId);
            ps.setInt(3, count);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean restoreSeats(int eventId, int count) {
        String sql = "UPDATE events SET available_seats = available_seats + ? WHERE event_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, count);
            ps.setInt(2, eventId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private Event mapEvent(ResultSet rs) throws SQLException {
        Event e = new Event();
        e.setEventId(rs.getInt("event_id"));
        e.setTitle(rs.getString("title"));
        e.setDescription(rs.getString("description"));
        e.setLocation(rs.getString("location"));
        e.setEventDate(rs.getDate("event_date"));
        e.setEventTime(rs.getTime("event_time"));
        e.setTicketPrice(rs.getDouble("ticket_price"));
        e.setTotalSeats(rs.getInt("total_seats"));
        e.setAvailableSeats(rs.getInt("available_seats"));
        e.setCategoryId(rs.getInt("category_id"));
        e.setCategoryName(rs.getString("category_name"));
        e.setImagePath(rs.getString("image_path"));
        e.setStatus(rs.getString("status"));
        e.setCreatedAt(rs.getTimestamp("created_at"));
        return e;
    }
}
